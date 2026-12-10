Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917930;
	b=JKyS6cjEn9sbVnlYUIISfiyMfqu/6hAmBFgT+baBsI0+aQR4EP8F2zgqnU8IdUhfJP9I
	 gP24R8FsgRfhM+sv6gYQOX8tOAKeucNNUE6aI05RuRAZo1k0jG2TRxIq+5Y2ZazqMVZ7P
	 e0Nppp17iAAfgbePzEKUFGOyklJvnCiWGVDdUCI+smlYvDveSwtXvf5BS+KONxWVhqvHi
	 rXX9axIY9FtEftals0DJSgql/EN35l45MNRUQN/oGAZcyGihXPuAVNZlQEcIQrp44N2ei
	 3RatQhHEeq2Bx2mfj7sQZ8mhxEOE2WWT1hf2NpEzmXokDYBZUb567Fp8M3k3FqZC4jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917930;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bNbO7ow4W/z+AZojnbavjh3wkTilVhbevHwlyMk6FMc=;
	b=xvBKpMA0T/J/WBQQND4/giJ0oGWaQfUJK5kR+inYz0ZgQp1EGLM46166qx3joyaKcphW
	 NvuvY0r5jrn7k7rxCAZlzam8t1lb/PUDeB/Tt3TjBGWxMBAQ8vkk9z0WE7t8OYEiih9O+
	 N0kz8gc6fCaUOA9FKD8Tr6ApwYsoynSx9TOtM+zUKWcn2a/EQfJMeBrZCxWWR4mA4f5Mp
	 xO1Heqf0OQwOeieM/RtD2qGnFzIow05irMZ817yuNMF3fT9LlrAVaijCTd+Ls0nMzROnU
	 g6/XT84J18JK+8sflVQXBdSmATUVKqchtCco6TBGu1ze2mFgB6ouveIhLCrkyezVEDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fJgnhZtj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B445606A31A;
	Thu, 10 Dec 2026 15:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fJgnhZtj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C043B1F0092B;
	Thu, 10 Dec 2026 15:52:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917930;
	bh=bNbO7ow4W/z+AZojnbavjh3wkTilVhbevHwlyMk6FMc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fJgnhZtjJR2nkInjsrMJgxeywFNWRAhBi8+vqg27ZFQhXIcs/SC8DmJ7MjXup/tgT
	 jE5tRR/OFDMXqPq3+SpsAzbyr54McsdDL3ZguJgXdZgJOggTyFFoBDVuNxPci1qJyT
	 /AAfhzlCEnpViIXnTnaiXI8frDBxaGfHH2jH2x2g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.1 405/443] tracing/histograms: Reject non-string fields for synthetic string fields
Date: Thu, 10 Dec 2026 14:40:08 +0100
Message-ID: <20261210134030.828505772@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -2095,7 +2095,7 @@ static int init_var_ref(struct hist_fiel
 	ref_field->is_signed = var_field->is_signed;
 	ref_field->flags |= var_field->flags &
 		(HIST_FIELD_FL_TIMESTAMP | HIST_FIELD_FL_TIMESTAMP_USECS |
-		 HIST_FIELD_FL_STACKTRACE);
+		 HIST_FIELD_FL_STRING | HIST_FIELD_FL_STACKTRACE);
 
 	if (system) {
 		ref_field->system = kstrdup(system, GFP_KERNEL);
@@ -3261,7 +3261,8 @@ static struct field_var *create_field_va
 		ret =  -ENOMEM;
 		goto err;
 	}
-	var->flags |= val->flags & HIST_FIELD_FL_STACKTRACE;
+	var->flags |= val->flags &
+		(HIST_FIELD_FL_STRING | HIST_FIELD_FL_STACKTRACE);
 
 	field_var->var = var;
 	field_var->val = val;
@@ -3870,13 +3871,15 @@ static int check_synth_field(struct synt
 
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


