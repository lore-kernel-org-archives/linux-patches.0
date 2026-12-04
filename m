Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384105;
	b=dHBCf4OoxWJkV9DKFmPu7ja2x6DzAZ7dZLGopsgXKEOZ8LJj4cnXv9ZBq9OIjG8ozXr+
	 QEe9kv9GRNVFpaNnDmt7RCIy9ne+KxIPIkX+aMorofl/TUNCFnO8TIQBSHobPnwtIQw4q
	 /PSKqBH1eNpbIIC+YzPbmg7g5VBJolBJhXZlcXR9Wu+FU8APewrCLUEVNuYstJw0iQqq8
	 FzOuqQ+Y5JuSShGSiUguNPD7s+rIvY0rrAuig5Egpu5Qpp2yeWU+QfjtreFfbVSoWo+aw
	 TshNzOZ59upNx1JV8Sx5c+Z7esJOavfLaX3NJautJAs26cZSoK8dBP02NR/674vaGTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384105;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NOiUp4RQAve9TVMVN6SAdTrMILvKQ2wBm3HIQL3l+xk=;
	b=JKh94NDPQcTYDObNgLnSZvLcmrMr+IvlfvPW8ltKRv4PMpilPxd9w/gOWLS3YDVw0GdF
	 7OflW6nb3m09ezdgCljQdhD2S89lCaq7VuGV6t3xJXjt+nKnxK6QwmiHgiSbteyTAHoTF
	 nDIOvPncHxRu2QKpb1Q5b3jLzbPOHj1znbMDxjy2+g7JAk3A0EUn2Rne/N4K2xbzQKXzs
	 utnfE2B4R98pjfTM2+KKvLOWgftu7jBoVmzeQp5i/SDUzeiUa84wEC+uXm/LmgUR4eXxA
	 4LtEAH4rMslX6v9eWYDyymZzCuiTexTeeK58O8jvmKI8JR1e2v0O8mk2YlwnwDUWJaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qnZRH5D2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BC2606A322;
	Fri,  4 Dec 2026 11:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qnZRH5D2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1531A1F000CE;
	Fri,  4 Dec 2026 11:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384105;
	bh=NOiUp4RQAve9TVMVN6SAdTrMILvKQ2wBm3HIQL3l+xk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qnZRH5D2mASZ+4gUSpK0zLMrlNsaD3Zugb/WLsNk0jP9JdwbOlns/e5+AT0nTXRWZ
	 tOQd/GF/sgyd6upqe6QhhF73y8H3Z5hHCZwCeruG9UuqWSqN+4i4XGL1FUx07wxMoi
	 7vhMuPYgtHlyYwageOH8X56Zeqv0Ejc+A5WQ/pxY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.12 496/555] tracing/filters: Check for missing operand after operator in parse_pred()
Date: Fri,  4 Dec 2026 19:08:59 +0900
Message-ID: <20261204100627.896123353@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

commit 42647658bdd8434a90c1b63391081396f36820ba upstream.

In parse_pred(), after matching the operator and skipping whitespace,
the filter string may terminate (str[i] == '\0') if the operand is
missing (e.g. "ip ==" or "common_pid ==").

For function events, the loop 'for (i++; str[i]; i++)' unconditionally
increments 'i' past the NUL terminator, causing an out-of-bounds read.
For other event types, allocating a predicate only to fail later during
value parsing is wasteful.

Check if 'str[i]' is NUL immediately after skipping whitespace after
the operator, and report FILT_ERR_INVALID_FILTER.

Cc: stable@vger.kernel.org
Fixes: 80765597bc58 ("tracing: Rewrite filter logic to be simpler and faster")
Link: https://patch.msgid.link/179323789181.740114.16161070743864669086.stgit@devnote2
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace_events_filter.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1583,6 +1583,11 @@ static int parse_pred(const char *str, v
 	while (isspace(str[i]))
 		i++;
 
+	if (!str[i]) {
+		parse_error(pe, FILT_ERR_INVALID_FILTER, pos + i);
+		goto err_free;
+	}
+
 	s = i;
 
 	pred = kzalloc(sizeof(*pred), GFP_KERNEL);


