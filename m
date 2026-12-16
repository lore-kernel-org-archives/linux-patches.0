Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433978;
	b=zIjD6Ik2chbriZw6BPWJO1P6bph3MhSQYzpgFCb4DNaoAVDT/abQ872sRDFjNp92XgTa
	 V39EDWmMfBOH9Dj1se110LqBKud8DjBnklqsQUMjWZJe/gkYhwEWyeyfP/xHJUaTZsDAZ
	 7WBzW60zJ6woEm1GKnXiCDb2PYYdoWevXbvt9kiK9gRFkc4S4Z+/gA3SMskeTChejoGk8
	 JbEGkbS8DwdxszpQSzduzQ0y15vcMWwvXkuBaXhwDZkQErquGJtnJclnDLIT7jz2sHFNT
	 Vlu6sa4Cr/WWu6OnpTEHVTvXCPLp4d52Nvo2UbaMub0xgffROuyxLguPrPDHyJiXskQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433978;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hm/k9Dd2twO/pTsMzyGD1PT3T5Jx54O+lE9PiiPOvKE=;
	b=ssB89486b/G6CL+kIpRw8uWOgsQt3v4BztM9Z5fTjioVQvHwoWdYfIovSp//ErDqCZ4n
	 WSroVy7pvHWtCNK/XTmUCv1SydXosFb1PIQRndMF+hJ+dGnRuRxk6ABG84XdKqX46uIVm
	 X7/KZaTD0fNw66bibyNEV0hs320m3LOcdURab1amrhxrV7zxW3O0H4gLkxac3N4p0XfUX
	 xJRpeUxPjh1dPtuu7xpyVKM+VH+SMt0EkQHWsxi7RCV60mjsYjfoDEXJnQLfPKeg8A2mO
	 v716Y6INHTeqtjBCax80jNE182jJhAKiwsl329XNTtlhW4P/e+V/i870xAQndgKytkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="FHh9QuB/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A3B606A31D;
	Wed, 16 Dec 2026 15:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FHh9QuB/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69E111F00936;
	Wed, 16 Dec 2026 15:12:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433977;
	bh=Hm/k9Dd2twO/pTsMzyGD1PT3T5Jx54O+lE9PiiPOvKE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FHh9QuB/13cc43SPvRM5fTAoGWwoakv3kva03UqOar7r2G4jqDlQ1XAKgpFsAz/9u
	 NEtf4/hNhRj5mBhm/WfSbLWQ3aDVojLVw1S/aiqTd4WBrxhhQkjRa61j29fHbRnkv0
	 9JfT0Nt81HagNHV0s+6WSTSC+cKGzF95ek36THqw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengfei Li <lipengfei28@xiaomi.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0369/1124] tracing: Wait for marker writers when copy_trace_marker is cleared
Date: Wed, 16 Dec 2026 15:41:50 +0100
Message-ID: <20261216145351.660088651@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Pengfei Li <ljdlns1987@gmail.com>

[ Upstream commit 2b237dc23a3957a6b8413cf31b686a3e5d871367 ]

Clearing copy_trace_marker removes the instance from marker_copies
without waiting for trace_marker writers still walking the list. If the
option is set again right away, a writer on that entry can revisit
instances and write the same marker twice.

Assisted-by: LLM
Link: https://patch.msgid.link/20261107110722.1241413-1-lipengfei28@xiaomi.com
Fixes: 7b382efd5e8a ("tracing: Allow the top level trace_marker to write into another instances")
Signed-off-by: Pengfei Li <lipengfei28@xiaomi.com>
Reviewed-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index 095f8111ec8ec..2f12607d205b6 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -4036,7 +4036,9 @@ int set_tracer_flag(struct trace_array *tr, u64 mask, int enabled)
 		break;
 
 	case TRACE_ITER(COPY_MARKER):
-		update_marker_trace(tr, enabled);
+		/* Writers of the top level trace_marker may still be on this instance */
+		if (update_marker_trace(tr, enabled) && !enabled)
+			synchronize_rcu();
 		/* update_marker_trace updates the tr->trace_flags */
 		return 0;
 	}
-- 
2.53.0



