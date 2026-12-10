Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913428;
	b=W9y65fwYPXDexjqVVMPCb6IhlkUCqoMhS4gn6q4JoAzQcBOlRluYskKkzQT3PVmIxIne
	 lCRU0kS0VKn5q9uz7+zMicVfJnv7lv7TFZIMBc/o3c0e+PT8mR/IRw36+JUa8Pt/pDNuk
	 awYzV46xKLaNx4FPV527COaC9Hd0Z2mNt+BjINyraMJYDiV9OX/jwDxQLDkMYaSdcLbHo
	 Lh1bse3xAvP5Wlle6Vt77NgKEvBbpl9+4kpxP9ip9zoBN9u1ZhY0iQdoz9boemVTWLRVD
	 PAwsIs9gZSk4jAwgDhgh5ue9iPigwI9bOkfoucMeU1Pyrdu63jl2zMjhQSTJ9Zet0IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913428;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c9P3m7JE6IG2rPNxoytvpv9EtvtyO5Nk2tn98WdcxxE=;
	b=B7mGrkUaaVsUNLhxRtDbK12b5B6+zePRIgTZDBQ64ivHX8swhRFb5dZjA6HrfUIV62X5
	 pWrqtQPUsxcAYnjxBZHJtxq0CyzYfBfgGFVpieqU45cuU3FjWJbv4pNdAc+kEsMAfawso
	 EMW263TiD5lozb5PJiKqtKYQri1DCqwMfVHz3ttjYIdgVguj9MJazx/TsuRvZZjAHgOif
	 SKWBiqmdZNui+aW2hoahPeiDX7kxctVWctTmdJ9bs/jxi2XnMzQkQbezXSG4I02uQGOFS
	 MNTkuYwuHKEapikCaba72QqgU91QPN7jd16T6LqZLB4gHgCHXzR8mNgmqOWBXoFEMlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W9REeIxb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28396606A687;
	Thu, 10 Dec 2026 14:37:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W9REeIxb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7857D1F0092B;
	Thu, 10 Dec 2026 14:37:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913428;
	bh=c9P3m7JE6IG2rPNxoytvpv9EtvtyO5Nk2tn98WdcxxE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W9REeIxbfTMYXY735AJ9Mx2JgWMTwI5yTrSVSt/hE7uYAO4aaBxJD6HlbcYIiVJEk
	 ldF82UtwZ8IUYcxMlYsltDqpm3QiOEh2M8nWvUF98VRBsQGDuVIfklnzQ0Cv4Cdp5O
	 fG8Rc8rMCAkZgfZZT8sn1dBhCeS+QMkWNG7sbr1s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.18 476/588] tracing/histograms: Reject non-string fields for synthetic string fields
Date: Thu, 10 Dec 2026 14:39:08 +0100
Message-ID: <20261210134044.028819984@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Lee Jones <lee@kernel.org>

commit c7868604fda5e937678653b8a7f67bdbeed3cb3c upstream.

In check_synth_field(), when a synthetic event field is a string
(field->is_string) and the histogram field does not match the "char["
dynamic string shortcut, validation falls through to the generic size
comparison (which also skips signedness checks for string fields).

Because a dynamic string synthetic field ("__data_loc char[]") has a
size of sizeof(u64), any 8-byte scalar histogram field, constant, or
pointer field (including FILTER_PTR_STRING fields that
create_hist_field() intentionally excludes from HIST_FIELD_FL_STRING)
passes the fallback check.  Its scalar value is then dereferenced as a
string pointer in get_field_size() and trace_string().  Likewise, an
8-byte scalar can match a char[8] static string synthetic field, or a
char[8] static string field can match an 8-byte scalar synthetic field
and leak a kernel pointer address.

Propagate HIST_FIELD_FL_STRING to variable references and field
variables (matching HIST_FIELD_FL_STACKTRACE, with variable aliases
already excluded from per-element string capture), and reject any
mismatch between HIST_FIELD_FL_STRING and field->is_string in
check_synth_field().

Cc: stable@vger.kernel.org
Fixes: b05e89ae7cf3 ("tracing: Accept different type for synthetic event fields")
Link: https://patch.msgid.link/20261201142918.1849179-2-lee@kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace_events_hist.c |   11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -2143,7 +2143,7 @@ static int init_var_ref(struct hist_fiel
 	ref_field->is_signed = var_field->is_signed;
 	ref_field->flags |= var_field->flags &
 		(HIST_FIELD_FL_TIMESTAMP | HIST_FIELD_FL_TIMESTAMP_USECS |
-		 HIST_FIELD_FL_STACKTRACE);
+		 HIST_FIELD_FL_STRING | HIST_FIELD_FL_STACKTRACE);
 
 	if (system) {
 		ref_field->system = kstrdup(system, GFP_KERNEL);
@@ -3348,7 +3348,8 @@ static struct field_var *create_field_va
 		ret =  -ENOMEM;
 		goto err;
 	}
-	var->flags |= val->flags & HIST_FIELD_FL_STACKTRACE;
+	var->flags |= val->flags &
+		(HIST_FIELD_FL_STRING | HIST_FIELD_FL_STACKTRACE);
 
 	field_var->var = var;
 	field_var->val = val;
@@ -3958,13 +3959,15 @@ static int check_synth_field(struct synt
 
 	field = event->fields[field_pos];
 
+	if (!!(hist_field->flags & HIST_FIELD_FL_STRING) != field->is_string)
+		return -EINVAL;
+
 	/*
 	 * A dynamic string synth field can accept static or
 	 * dynamic. A static string synth field can only accept a
 	 * same-sized static string, which is checked for later.
 	 */
-	if (strstr(hist_field->type, "char[") && field->is_string
-	    && field->is_dynamic)
+	if (field->is_string && field->is_dynamic)
 		return 0;
 
 	if (!!(hist_field->flags & HIST_FIELD_FL_STACKTRACE) != field->is_stack)


