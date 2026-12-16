Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433915;
	b=jWzOdTusK5aykY7jDDNKql/csl5pgr6fPHCQQIUQggRGCaagHnDdfwMJ5FpcM/Qyr8J+
	 ScHpTfUACHyMRrfDHKxoHpoiym5cCxSYmXdyRF7oFrdiX9m+0IBte0Eknzf20aVIwZZbA
	 8rdLAeZqExsCZL73uQhgFBLP2Dd2vcKgX+GmdB56DnNINAr1tXcGfwWzgrjyvLK8YNKeF
	 sgKj19Lyv7jXiOeZLm+Xgw1qjIZlnGnKRm7b7KmCenvu9EHOvmljBiNwHFVn5c/HPTUs4
	 DxD08Ug7hfEpe7bNN9EWVdMQLhRgL9sBdANEsKyi4cUF61H+nag9Uzr/pyPeAjUCr+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433915;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=of06ofV1lmAWyioqMLaRuUbF3de8Av87KcmZwoFxlpo=;
	b=vIEkAUiNcgraM/ukDd2KLmjuGReWoexridAHJRri2qbMu1iNaTtRe+vgRSiyYMBdEuVQ
	 /WC/pJ5y8rkPxa3/qcGKNnfKrBiDHug22sAF+XPPbegXUfSIWnI8SFGSVCa3IIFNHTDe6
	 /JmWxYdvp/+XBqiWz9UMxJVqlcmkfSVXNsWtcyuXKZLC9zWhVk8BeKDW/P7k+wTg41sG5
	 M8iwK63jqew6IhuC9OdP5UyiwT823Kv07/LGsa3OansDnFT09+Y5pzI3tPqwp6DRHpGZj
	 O6CYpyTKC3ZQlGG/33lf6ZzaKXJ32zgH40kBMkFaw9untbWibbpMhXQQ3332oaobz0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YxIdo3YS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDAF606A324;
	Wed, 16 Dec 2026 15:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YxIdo3YS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EF761F01567;
	Wed, 16 Dec 2026 15:11:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433915;
	bh=of06ofV1lmAWyioqMLaRuUbF3de8Av87KcmZwoFxlpo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YxIdo3YSobKZv1rMs4D8SnSMBngD4Yl2PpEhLCH6kfzt80uwQ8MvopQGGItuDQJGL
	 +jwXujsih2f6cgjg7Lgkx4hy7iKUW74byj3dMJpYITQFw/G1zjOUGeR6SBGJRKAuGs
	 DDvO+zdgxybVnj6LxYhCZGXU7IPgwjMyIg+8oUkc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jaewon Jung <jaewon8868@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0367/1124] tracing: Keep copying markers when one instance is stopped
Date: Wed, 16 Dec 2026 15:41:48 +0100
Message-ID: <20261216145351.610061346@linuxfoundation.org>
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

From: Jaewon Jung <jaewon8868@gmail.com>

[ Upstream commit 09ee6ce0a9496b39cb8682101912e8f9291df61d ]

When several instances enable copy_trace_marker, stopping one instance
can prevent the remaining buffers from receiving markers.

Continue copying text and raw markers even if one copy fails. Return the
largest successful write length, or -ENODEV if no write succeeds.

Link: https://patch.msgid.link/20261104232046.32519-1-jaewon8868@gmail.com
Fixes: 7b382efd5e8a ("tracing: Allow the top level trace_marker to write into another instances")
Signed-off-by: Jaewon Jung <jaewon8868@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index 43547e4165458..095f8111ec8ec 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -6360,9 +6360,10 @@ tracing_mark_write(struct file *filp, const char __user *ubuf,
 	if (tr == &global_trace) {
 		guard(rcu)();
 		list_for_each_entry_rcu(tr, &marker_copies, marker_list) {
-			written = write_marker_to_buffer(tr, buf, cnt, ip);
-			if (written < 0)
-				break;
+			ssize_t w = write_marker_to_buffer(tr, buf, cnt, ip);
+
+			if (w >= 0 && w > written)
+				written = w;
 		}
 	} else {
 		written = write_marker_to_buffer(tr, buf, cnt, ip);
@@ -6439,9 +6440,10 @@ tracing_mark_raw_write(struct file *filp, const char __user *ubuf,
 	if (tr == &global_trace) {
 		guard(rcu)();
 		list_for_each_entry_rcu(tr, &marker_copies, marker_list) {
-			written = write_raw_marker_to_buffer(tr, buf, cnt);
-			if (written < 0)
-				break;
+			ssize_t w = write_raw_marker_to_buffer(tr, buf, cnt);
+
+			if (w >= 0 && w > written)
+				written = w;
 		}
 	} else {
 		written = write_raw_marker_to_buffer(tr, buf, cnt);
-- 
2.53.0



