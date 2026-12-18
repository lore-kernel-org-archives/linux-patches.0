Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635955;
	b=F9r8qDDC8XQGyNngsp6sMmMBMcnNQhMlcGUfE7QWy5T6MT7jf1HeQB5W+ZhFWFwk+w3R
	 vcLON05GeMykiEcZ6DtX5PvdHx61NUTgF1sFMsQgKrTv0q7YKbWiYtOS7U68kzzXkUOpF
	 U3H6v5TSkSrgvCgxZ1EgkPFCrtYasYDkiLvcViIOS9rjTWyZG8aEoYLsvnqv6oE2FD3NE
	 +hDYsSkdfkHza3jC9aCXp0+AiS2JfrVlQJmNSr8LfdcxTeZxctszQcZGoxi7NU9d3n135
	 SJp61kvcB57I/eGw/UvzboOwx62AJSaGVMTAmG9jPtJS9Keo1V70spDsJoZvg87KpTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635955;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LQizDUgz8fAYKvpcVr4RejLS/bkPsoE2duac6jZVR/U=;
	b=1GH2isc3vKAKZyqhOP5i95bqnbexTbzp4Zq7h9VMWv6BxamyMegzZWkiDPZIFyT8YM9s
	 0lUh26QzgHBEyOrsp5XfBeN0UWGR84Gmyi7BEuDU37E4Xftb50Rew4xWqRhtaG/s7+8AO
	 TefQeKGAc4J4XV99rhFAbDTBhc/S3Hx+ZiUpy6ZcXpA9zff3pVN2AgR0eIeVx6MEwN9Q8
	 l7WRKb/Q4tzJY9ob+4pMqpnKwF410+iXghSPSgVJxrtGXoEPeeBIVSLfLCUBjYBCnp6PU
	 T39nB7387geqOAGr06kFhMTIfVs3MS3nt4KtztUh1QGfQe4ytFV4DK9XynkqFLC2j6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqeomR9s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56562606A32D;
	Fri, 18 Dec 2026 23:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqeomR9s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DF8C1F000DB;
	Fri, 18 Dec 2026 23:19:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797635955;
	bh=LQizDUgz8fAYKvpcVr4RejLS/bkPsoE2duac6jZVR/U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PqeomR9scVIKVCwV4vwEPAhV7Dvsb4ScBAtSAUtMkju6DyIlrpnQryQnsIzNEwXDI
	 2AZXEi7VLAuc7ajvpL7TOQ1A9ItqNXJqO76IRds1zdy0RHX/uiNvZ6yBoY/iT08jqq
	 K4SLVkPDly8D62E+Jl5DJPE2FUuwRSXSGtN0fU/O99/MXYdpDR2E3UUfB8y6c0lAsK
	 awCDDl7xl6EEblQMiPhRigQQ/08c6FGC5eXpIfJhbXGc7jxJ8ZkJc39bNVmPlR9TFK
	 2YOfgmBPPGCGU3vomUp5rfhvE0eU7uJOx5YcdR8Afl1jwOKdguowikpf/Moyfiur49
	 vvhp6DEnO6o1w==
From: Miguel Ojeda <ojeda@kernel.org>
To: mchehab+huawei@kernel.org
Cc: corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mchehab@kernel.org,
	Randy Dunlap <rdunlap@infradead.org>,
	patches@lists.linux.dev,
	rust-for-linux@vger.kernel.org,
	skhan@linuxfoundation.org,
	Miguel Ojeda <ojeda@kernel.org>
Subject: Re: [PATCH v3 08/13] docs: maintainers_include: add a filtering javascript
Date: Sat, 19 Dec 2026 00:19:04 +0100
Message-ID: <20261218231904.92344-1-ojeda@kernel.org>
In-Reply-To: <6f87c233351595358fddba11d42171be464f0a65.1778309595.git.mchehab+huawei@kernel.org>
References: <6f87c233351595358fddba11d42171be464f0a65.1778309595.git.mchehab+huawei@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, 09 May 2026 08:56:41 +0200 Mauro Carvalho Chehab <mchehab+huawei@kernel.org> wrote:
>
> -            output += "\n" + name + "\n"
> -            output += "~" * len(name) + "\n"
> -
> +            output += f"  * - {name}\n"

The entries used to be sections, and thus each of them had an anchor,
which were quite useful to point people to a particular entry, e.g.:

  https://docs.kernel.org/process/maintainers.html#rust

Was there a reason to drop them, or could we add them back? I used them
in e.g. https://rust-for-linux.com

My LLM proposes the patch below, which seems reasonable, but I don't
know if there are other constraints here or e.g. if this hurts the other
rendering formats.

Thanks!

Cheers,
Miguel

-- >8 --
From: Miguel Ojeda <ojeda@kernel.org>
Date: Fri, 18 Dec 2026 16:23:08 +0000
Subject: [RFC PATCH] docs: maintainers_include: restore the anchors of the
 entries

Before commit 11bb115dd5b0 ("docs: maintainers_include: add a filtering
javascript"), each entry of the `MAINTAINERS` file was rendered as a
section, and thus one could link to a particular entry, for instance:

    https://docs.kernel.org/process/maintainers.html#rust

Since that commit, each entry is rendered as a row of a table instead.
Rows do not get an ID, and thus those links do not lead to their entry
anymore.

Thus restore the anchors by making the name of each entry an implicit
hyperlink target, like the ones that section titles generate, through
a small role. This way, the IDs are generated in the same way they
were: applying this change on top of that commit gives every one of its
3258 entries the same ID it had before it (in a `SPHINXDIRS=process`
build).

For instance, the name of the entry above is now rendered as:

    <td><p><span id="rust">RUST</span></p></td>

Implicit targets are used rather than explicit ones (e.g. inline
internal targets, which would not need a role) since Sphinx registers
the explicit ones as labels for the entire documentation, i.e. the
names of the entries would be mixed with the labels that `:ref:` uses.
For instance, `switchdev` and `vga_switcheroo` are labels elsewhere
already.

The node is a generic inline one rather than a `target` one, since the
latter adds a label per entry to the LaTeX output and makes the text
builder of Sphinx drop the names. This way, the generated LaTeX and
Texinfo files are the same as before.

Finally, backslashes and backquotes in the names are escaped, since
otherwise a backquote could end the role early and a backslash could
escape its closing delimiter.

Signed-off-by: Miguel Ojeda <ojeda@kernel.org>
---
The link that was shown when hovering over the title of an entry was
also useful to notice and copy the URLs, but this does not add it.

 Documentation/sphinx/maintainers_include.py | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/Documentation/sphinx/maintainers_include.py b/Documentation/sphinx/maintainers_include.py
index 7ffe19b5ed58..336032192d38 100755
--- a/Documentation/sphinx/maintainers_include.py
+++ b/Documentation/sphinx/maintainers_include.py
@@ -19,7 +19,7 @@ import re

 from glob import glob

-from docutils import statemachine
+from docutils import nodes, statemachine, utils
 from docutils.parsers.rst.directives.misc import Include

 #
@@ -265,6 +265,17 @@ class MaintainersParser:
         self.field_prev = field


+def subsystem_role(name, rawtext, text, lineno, inliner, options=None, content=None):
+    """Make a subsystem name an implicit hyperlink target, to give it an ID"""
+    # pylint: disable=R0913, R0917, W0613
+
+    node = nodes.inline(rawtext, text)
+    node["names"].append(nodes.fully_normalize_name(utils.unescape(text)))
+    inliner.document.note_implicit_target(node)
+
+    return [node], []
+
+
 class MaintainersInclude(Include):
     """MaintainersInclude (``maintainers-include``) directive"""

@@ -290,7 +301,8 @@ class MaintainersInclude(Include):

         for name in entries:
             fields = maint_parser.maint_entries[name]
-            output += f"  * - {name}\n"
+            escaped = name.replace("\\", "\\\\").replace("`", "\\`")
+            output += f"  * - :maintainers-subsystem:`{escaped}`\n"
             tag = "-"
             for field, lines in fields.items():
                 field_name = maint_parser.fields.get(field, field)
@@ -408,6 +420,7 @@ def setup(app):

     app.add_directive("maintainers-include", MaintainersInclude)
     app.add_directive("maintainers-profile-toc", MaintainersProfile)
+    app.add_role("maintainers-subsystem", subsystem_role)

     app.connect("html-page-context", add_filter_script)


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
--
2.56.1
