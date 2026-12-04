"""Private desktop workbench for the tested Integrity Guardian R02 engine.

Run with Python 3.12+ and Tk. No web server, uploads, AI providers or background
service. Use a private local folder outside repositories and public/synced roots.
"""
import json
import re
import subprocess
import sys
import time
import uuid
from pathlib import Path
import tkinter as tk
from tkinter import filedialog, messagebox, ttk

import wpa_integrity_guardian as engine

VERSION = "1.0.0-rc1"
REPO = Path(__file__).resolve().parents[1]
MAX_REPORT = 8 * 1024 * 1024
NAME = re.compile(r"[A-Za-z0-9_-][A-Za-z0-9_.-]*\.txt", re.I)
RECOMMENDATIONS = ("REVIEW_REQUIRED", "REQUEST_AUTHOR_RESPONSE", "REQUEST_CORRECTION",
                   "FURTHER_SOURCE_CHECK_REQUIRED", "REFER_TO_EDITOR")


def private_workspace(value):
    root = Path(value).resolve(strict=True)
    if (not root.is_dir() or root.is_relative_to(REPO)
            or any((p / ".git").exists() for p in (root, *root.parents))):
        raise ValueError("Choose a private folder outside Git and the WPA website.")
    return root


def file_record(root, name):
    if not isinstance(name, str) or not NAME.fullmatch(name):
        raise ValueError("Use a simple TXT filename (Latin letters, digits, hyphen).")
    path = root / name
    if path.is_symlink() or not path.is_file() or path.resolve().parent != root:
        raise ValueError("Select a regular TXT file directly inside the review folder.")
    raw = engine.read_bounded(path)
    engine.text_tokens(raw.decode("utf-8", errors="strict"))
    return {"path": name, "sha256": engine.sha(raw)}


def reference_record(doi, title, year, author, confirmed):
    doi = engine.canonical_doi(doi)
    title = title.strip()
    author = author.strip()
    if not title or len(title) > 1000 or len(author) > 300:
        raise ValueError("Enter the cited title; author is optional.")
    year = year.strip()
    if not re.fullmatch(r"\d{4}", year) or not 1000 <= int(year) <= 3000:
        raise ValueError("Enter the cited four-digit publication year.")
    record = {"doi": doi, "title": title, "year": int(year),
              "public_doi_confirmed": confirmed is True}
    if author:
        record["first_author_family"] = author
    return record


def make_request(root, document, references, sources):
    root = private_workspace(root)
    if len(references) > engine.MAX_REFERENCES or len(sources) > engine.MAX_SOURCES:
        raise ValueError("Review input limit exceeded.")
    doc = file_record(root, document)
    refs = []
    seen = set()
    for index, r in enumerate(references, 1):
        checked = reference_record(r["doi"], r["title"], str(r["year"]),
                                   r.get("first_author_family", ""),
                                   r.get("public_doi_confirmed"))
        if checked["doi"] in seen:
            raise ValueError("Duplicate DOI; keep one reference record per DOI.")
        seen.add(checked["doi"])
        refs.append({"id": f"R{index:03d}", **checked})
    snapshots = []
    for index, s in enumerate(sources, 1):
        # Rights and identity gate before reading any source bytes.
        if not engine.source_authorised(s):
            raise ValueError("Source rights or identity not confirmed.")
        record = file_record(root, s["path"])
        if record["path"].casefold() == doc["path"].casefold():
            raise ValueError("The manuscript itself cannot be its comparison source.")
        snapshots.append({"id": f"S{index:03d}", **record,
                          **{key: s[key] for key in ("kind", "source_url", "locator",
                              "rights_basis", "rights_evidence",
                              "comparison_permission_confirmed", "source_identity_confirmed")}})
    return {"schema": engine.SCHEMA, "document": doc,
            "references": refs, "sources": snapshots}


def new_path(root, label):
    return private_workspace(root) / f"{label}-{uuid.uuid4().hex}.json"


def report_bytes(path):
    if path.is_symlink() or not path.is_file():
        raise ValueError("Regular report file required.")
    raw = engine.read_bounded(path, MAX_REPORT)
    report = json.loads(raw)
    if (not isinstance(report, dict)
            or report.get("schema") != "wpa-integrity-review-report/1.0"
            or report.get("status") != "REVIEW_REQUIRED"
            or not isinstance(report.get("references"), list)
            or len(report["references"]) > engine.MAX_REFERENCES
            or not isinstance(report.get("sources"), list)
            or len(report["sources"]) > engine.MAX_SOURCES
            or not isinstance(report.get("document_sha256"), str)
            or not re.fullmatch(r"[a-f0-9]{64}", report["document_sha256"])
            or not isinstance(report.get("request_sha256"), str)
            or not re.fullmatch(r"[a-f0-9]{64}", report["request_sha256"])
            or report.get("human_gate") != "PENDING"
            or report.get("publication_authorised") is not False
            or report.get("plagiarism_verdict") is not None):
        raise ValueError("Invalid or unsafe review report.")
    return raw, report


def reviewer_draft(report_path, identity, conflicts, assessment, author_response, recommendation, expected_sha):
    raw, report = report_bytes(report_path)
    if engine.sha(raw) != expected_sha:
        raise ValueError("Report changed; reopen and review the exact version.")
    identity, conflicts, assessment = (x.strip() for x in (identity, conflicts, assessment))
    if not identity or not conflicts or len(assessment) < 20:
        raise ValueError("Reviewer name, conflict declaration and substantive assessment required.")
    if recommendation not in RECOMMENDATIONS:
        raise ValueError("Choose a review recommendation.")
    if any(len(x) > 12000 for x in (identity, conflicts, assessment, author_response)):
        raise ValueError("Reviewer note length limit exceeded.")
    return {"schema": "wpa-integrity-reviewer-draft/1.0", "workbench": VERSION,
            "created_at": engine.now(), "report_sha256": engine.sha(raw),
            "document_sha256": report["document_sha256"],
            "reviewer": identity, "conflict_declaration": conflicts,
            "assessment": assessment, "author_response": author_response.strip(),
            "recommendation": recommendation, "reviewer_authenticated": False,
            "independence_verified": False, "editor_decision": None,
            "status": "UNSIGNED_REVIEWER_DRAFT", "human_gate": "PENDING",
            "publication_authorised": False}


class Workbench:
    def __init__(self, root):
        self.root = root
        self.workspace = None
        self.document = ""
        self.references = []
        self.sources = []
        self.process = None
        self.report = None
        self.report_path = None
        self.report_sha = None
        self.job_path = None
        self.deadline = None
        self.status = tk.StringVar(value="Изберете приватна локална папка.")
        self.folder_label = tk.StringVar(value="Не е избрана")
        self.doc_label = tk.StringVar(value="Не е избран")
        self.network = tk.BooleanVar(value=False)
        self.root.title("WPA · Integrity Guardian R02 — локална рецензентска работна околина")
        self.root.geometry("900x760")
        self.root.minsize(720, 580)
        self.root.protocol("WM_DELETE_WINDOW", self.close)
        frame = ttk.Frame(root, padding=14)
        frame.pack(fill="both", expand=True)
        ttk.Label(frame, text="WPA INTEGRITY GUARDIAN · WORKBENCH RC1",
                  font=("TkDefaultFont", 14, "bold")).pack(anchor="w")
        ttk.Label(frame, wraplength=790, text=(
            "Приватна локална работа. Само UTF-8 TXT; максимум 512 KiB и 80.000 "
            "токени по датотека. Нема автоматска пресуда за плагијат. "
            "Не користете Git, јавна или синхронизирана папка.")).pack(anchor="w", pady=(4, 10))
        self.controls = []
        self.button(frame, "1. Избери приватна папка", self.choose_workspace)
        ttk.Label(frame, textvariable=self.folder_label, wraplength=790).pack(anchor="w")
        self.button(frame, "2. Избери ракопис (TXT)", self.choose_document)
        ttk.Label(frame, textvariable=self.doc_label, wraplength=790).pack(anchor="w")
        inputs = ttk.Frame(frame)
        inputs.pack(fill="both", expand=True, pady=8)
        inputs.columnconfigure(0, weight=1)
        inputs.columnconfigure(1, weight=1)
        inputs.rowconfigure(0, weight=1)
        refs = ttk.LabelFrame(inputs, text="3. Цитирани јавни DOI")
        refs.grid(row=0, column=0, sticky="nsew", padx=(0, 4))
        src = ttk.LabelFrame(inputs, text="4. Овластени изворни TXT")
        src.grid(row=0, column=1, sticky="nsew", padx=(4, 0))
        self.ref_list = tk.Listbox(refs, height=7, exportselection=False)
        self.ref_list.pack(fill="both", expand=True, padx=6, pady=6)
        self.src_list = tk.Listbox(src, height=7, exportselection=False)
        self.src_list.pack(fill="both", expand=True, padx=6, pady=6)
        self.controls.extend([self.ref_list, self.src_list])
        self.button(refs, "Додај DOI", self.add_reference)
        self.button(refs, "Отстрани избран DOI", self.remove_reference)
        self.button(src, "Додај овластен извор", self.add_source)
        self.button(src, "Отстрани избран извор", self.remove_source)
        check = ttk.Checkbutton(frame, text="Дозволи мрежна проверка само на поединечно потврдени јавни DOI",
                                variable=self.network)
        check.pack(anchor="w", pady=4)
        self.controls.append(check)
        bar = ttk.Frame(frame)
        bar.pack(fill="x", pady=4)
        self.button(bar, "5. Изврши проверка", self.start, side="left")
        self.cancel_button = ttk.Button(bar, text="Запри", command=self.cancel, state="disabled")
        self.cancel_button.pack(side="left", padx=5)
        self.button(bar, "6. Рецензентска белешка", self.note, side="left")
        self.button(bar, "Отвори постоен извештај", self.open_report, side="left")
        ttk.Label(frame, textvariable=self.status, wraplength=800).pack(anchor="w", pady=4)
        result_frame = ttk.LabelFrame(frame, text="Доказен извештај · HUMAN GATE PENDING")
        result_frame.pack(fill="both", expand=True)
        self.result = tk.Text(result_frame, height=11, wrap="word", state="disabled")
        scroll = ttk.Scrollbar(result_frame, command=self.result.yview)
        self.result.configure(yscrollcommand=scroll.set)
        scroll.pack(side="right", fill="y")
        self.result.pack(side="left", fill="both", expand=True)

    def button(self, parent, title, command, side="top"):
        button = ttk.Button(parent, text=title, command=command)
        button.pack(side=side, anchor="w", padx=4, pady=2)
        self.controls.append(button)
        return button

    def error(self, error):
        messagebox.showerror("WPA · Проверка", str(error), parent=self.root)

    def choose_workspace(self):
        chosen = filedialog.askdirectory(parent=self.root, mustexist=True)
        if not chosen:
            return
        try:
            folder = private_workspace(chosen)
        except (OSError, ValueError) as exc:
            self.error(exc)
            return
        if not messagebox.askyesno("Приватност",
                "Потврдувате дека ова е приватна локална папка, без јавно споделување "
                "или автоматска синхронизација?", parent=self.root):
            return
        self.workspace = folder
        self.document = ""
        self.references.clear()
        self.sources.clear()
        self.network.set(False)
        self.folder_label.set(str(folder))
        self.doc_label.set("Не е избран")
        self.report = self.report_path = None
        self.refresh()
        self.show_text("")
        self.status.set("Изберете ракопис и, по потреба, DOI/извори.")

    def select_txt(self):
        if self.workspace is None:
            raise ValueError("Најпрво изберете приватна папка.")
        name = filedialog.askopenfilename(parent=self.root, initialdir=self.workspace,
                                          filetypes=[("UTF-8 text", "*.txt")])
        if not name:
            return None
        path = Path(name)
        if path.parent.resolve() != self.workspace or not NAME.fullmatch(path.name):
            raise ValueError("Изберете TXT со едноставно име директно во приватната папка.")
        if path.is_symlink() or not path.is_file():
            raise ValueError("Симболички врски не се дозволени.")
        return path.name

    def choose_document(self):
        try:
            name = self.select_txt()
            if name:
                self.document = name
                self.doc_label.set(name)
        except (OSError, ValueError) as exc:
            self.error(exc)

    def dialog(self, title, fields, checks, submit):
        win = tk.Toplevel(self.root)
        win.title(title)
        win.transient(self.root)
        win.grab_set()
        body = ttk.Frame(win, padding=12)
        body.pack(fill="both", expand=True)
        variables = {}
        for key, label, options in fields:
            ttk.Label(body, text=label).pack(anchor="w", pady=(4, 0))
            variable = tk.StringVar(value=options[0] if options else "")
            variables[key] = variable
            if options:
                ttk.Combobox(body, textvariable=variable, values=options,
                             state="readonly", width=62).pack(fill="x")
            else:
                ttk.Entry(body, textvariable=variable, width=65).pack(fill="x")
        for key, label in checks:
            variable = tk.BooleanVar(value=False)
            variables[key] = variable
            ttk.Checkbutton(body, text=label, variable=variable).pack(anchor="w", pady=3)
        def accept():
            try:
                submit({key: variable.get() for key, variable in variables.items()})
            except (OSError, ValueError, KeyError) as exc:
                messagebox.showerror("WPA", str(exc), parent=win)
                return
            win.destroy()
        ttk.Button(body, text="Потврди", command=accept).pack(anchor="w", pady=8)
        ttk.Button(body, text="Откажи", command=win.destroy).pack(anchor="w")
        win.bind("<Escape>", lambda _: win.destroy())

    def add_reference(self):
        if len(self.references) >= engine.MAX_REFERENCES:
            self.error("Максимум 20 DOI по проверка.")
            return
        def add(values):
            record = reference_record(values["doi"], values["title"], values["year"],
                                      values["author"], values["confirmed"])
            if any(r["doi"] == record["doi"] for r in self.references):
                raise ValueError("DOI веќе е внесен.")
            self.references.append(record)
            self.refresh()
        self.dialog("Јавен библиографски запис",
                    [("doi", "DOI", None), ("title", "Наслов како што е цитиран", None),
                     ("year", "Година на публикација", None), ("author", "Презиме на прв автор (опционално)", None)],
                    [("confirmed", "Потврдувам дека DOI е јавен и може да се испрати до научниот регистар.")], add)

    def add_source(self):
        if len(self.sources) >= engine.MAX_SOURCES:
            self.error("Максимум 12 изворни датотеки.")
            return
        try:
            name = self.select_txt()
        except (ValueError, OSError) as exc:
            self.error(exc)
            return
        if not name:
            return
        def add(values):
            record = {"path": name, **values}
            if not engine.source_authorised(record):
                raise ValueError("Потребни се HTTPS извор, точна локација, доказ за права и двете потврди.")
            self.sources.append(record)
            self.refresh()
        self.dialog("Овластен извор · " + name,
                    [("kind", "Категорија", ("EXTERNAL_SOURCE_SNAPSHOT", "WPA_CORPUS")),
                     ("source_url", "Официјален HTTPS линк (не се презема автоматски)", None),
                     ("locator", "Верзија, страница или секција", None),
                     ("rights_basis", "Основа за споредба", tuple(sorted(engine.RIGHTS))),
                     ("rights_evidence", "Доказ за право на споредба", None)],
                    [("comparison_permission_confirmed", "Проверив дека е дозволена споредбата."),
                     ("source_identity_confirmed", "Проверив идентитет и верзија на изворот.")], add)

    def refresh(self):
        self.ref_list.delete(0, "end")
        self.src_list.delete(0, "end")
        for record in self.references:
            self.ref_list.insert("end", record["doi"] + (" · ЈАВЕН" if record["public_doi_confirmed"] else " · ЛОКАЛНО"))
        for record in self.sources:
            self.src_list.insert("end", record["path"] + " · " + record["kind"])

    def remove_reference(self):
        selection = self.ref_list.curselection()
        if selection:
            del self.references[selection[0]]
            self.refresh()

    def remove_source(self):
        selection = self.src_list.curselection()
        if selection:
            del self.sources[selection[0]]
            self.refresh()

    def show_text(self, value):
        self.result.configure(state="normal")
        self.result.delete("1.0", "end")
        self.result.insert("1.0", value)
        self.result.configure(state="disabled")

    def busy(self, value):
        for control in self.controls:
            control.configure(state="disabled" if value else "normal")
        self.cancel_button.configure(state="normal" if value else "disabled")

    def start(self):
        if self.process is not None:
            return
        try:
            if self.workspace is None or not self.document:
                raise ValueError("Изберете приватна папка и ракопис.")
            request = make_request(self.workspace, self.document, self.references, self.sources)
            network = self.network.get()
            count = sum(r["public_doi_confirmed"] for r in request["references"])
            if network and not messagebox.askyesno(
                    "Надворешна проверка",
                    f"До Crossref/DataCite може да се испратат само {count} потврдени јавни DOI. "
                    "Давате согласност за оваа проверка?", parent=self.root):
                return
            self.launch(request, network)
        except (OSError, ValueError, KeyError) as exc:
            self.error(exc)

    def launch(self, request, network=False):
        self.report = self.report_path = None
        self.show_text("")
        self.job_path = new_path(self.workspace, "request")
        self.output_path = new_path(self.workspace, "report")
        engine.write_private(self.job_path, request)
        self.request_sha = engine.sha(engine.read_bounded(self.job_path))
        self.document_sha = request["document"]["sha256"]
        command = [sys.executable, str(Path(engine.__file__).resolve()), "review",
                   str(self.job_path), "--out", str(self.output_path)]
        if network:
            command.append("--network-public-dois")
        self.process = subprocess.Popen(command, cwd=self.workspace, stdin=subprocess.DEVNULL,
                                        stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        self.deadline = time.monotonic() + 420
        self.busy(True)
        self.status.set("Проверка во тек · не се испраќа текст од ракопис.")
        self.root.after(100, self.poll)

    def poll(self):
        if self.process is None:
            return
        result = self.process.poll()
        if result is None:
            if time.monotonic() >= self.deadline:
                self.cancel()
                self.status.set("Прекин по истек на временското ограничување. Нема прифатен извештај.")
            else:
                self.root.after(100, self.poll)
            return
        self.process = None
        self.busy(False)
        if result != 0:
            self.status.set("Проверката не успеа. Нема прифатен извештај.")
            return
        try:
            raw, report = report_bytes(self.output_path)
            if (report["request_sha256"] != self.request_sha
                    or report["document_sha256"] != self.document_sha):
                raise ValueError("Request or document binding mismatch.")
            self.display_report(self.output_path, raw, report)
        except (OSError, ValueError, KeyError, TypeError) as exc:
            self.status.set("Извештајот не е прифатен.")
            self.error(exc)

    def display_report(self, path, raw, report):
        self.report_path, self.report = path, report
        self.report_sha = engine.sha(raw)
        self.show_text(json.dumps(report, ensure_ascii=False, indent=2))
        self.status.set(f"Преглед задолжителен · {len(report['references'])} DOI · "
                        f"{len(report['sources'])} извори · HUMAN GATE PENDING · {path.name}")

    def open_report(self):
        if self.workspace is None:
            self.error("Изберете приватна папка.")
            return
        path = filedialog.askopenfilename(parent=self.root, initialdir=self.workspace,
                                          filetypes=[("JSON report", "*.json")])
        if not path:
            return
        try:
            path = Path(path)
            if path.is_symlink() or path.resolve().parent != self.workspace:
                raise ValueError("Извештајот мора да е во избраната приватна папка.")
            raw, report = report_bytes(path)
            self.display_report(path, raw, report)
            self.status.set("Увезен непотпишан извештај · потеклото не е автентицирано · HUMAN GATE PENDING")
        except (OSError, ValueError, KeyError, TypeError) as exc:
            self.error(exc)

    def save_note(self, identity, conflicts, assessment, response, recommendation):
        if self.report_path is None:
            raise ValueError("Потребен е извештај.")
        if self.report_path.resolve().parent != self.workspace:
            raise ValueError("Report must remain in the private workspace.")
        draft = reviewer_draft(self.report_path, identity, conflicts, assessment,
                               response, recommendation, self.report_sha)
        path = new_path(self.workspace, "reviewer-draft")
        engine.write_private(path, draft)
        self.status.set("Зачувана непотпишана рецензентска белешка · " + path.name)
        return path

    def note(self):
        if self.report_path is None:
            self.error("Најпрво извршете проверка или отворете извештај.")
            return
        self.dialog("Рецензентско досие — непотпишан нацрт",
                    [("identity", "Име на рецензентот (самодекларирано)", None),
                     ("conflicts", "Изјава за судир на интереси", None),
                     ("assessment", "Проверени извори, цитати, контекст, повторна употреба; наод", None),
                     ("response", "Одговор на авторот (ако постои)", None),
                     ("recommendation", "Препорака", RECOMMENDATIONS)], [],
                    lambda v: self.save_note(v["identity"], v["conflicts"], v["assessment"],
                                             v["response"], v["recommendation"]))

    def cancel(self):
        if self.process is None:
            return
        child, self.process = self.process, None
        if child.poll() is None:
            child.terminate()
            try:
                child.wait(timeout=2)
            except subprocess.TimeoutExpired:
                child.kill()
                child.wait(timeout=2)
        self.report = self.report_path = None
        self.busy(False)
        self.status.set("Прекинато · делумни локални датотеки не се прифатен извештај.")

    def close(self):
        if self.process is not None:
            if not messagebox.askyesno("WPA", "Да се прекине тековната проверка?", parent=self.root):
                return
            self.cancel()
        self.root.destroy()


def main():
    root = tk.Tk()
    Workbench(root)
    root.mainloop()


if __name__ == "__main__":
    main()
