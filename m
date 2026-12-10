Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913803;
	b=hmdp2PZQk4s6NVMc16UHRcJpF2tUByIDoJdj73mVJs7pLmrzAjV6JKqjJDECma46PRlE
	 CBLgTla2hg+CJusyTmheedNkRIqfmBUTbEieItOLsfOOWIKVaDIMQ4EwIm32pvCFlXPEc
	 E5C21yXtehVI8fUa6wp0C0tE7paxvFWTRxuKKRJdrZVPiNl2zaVzN1vSjQ6YAw1Jja63B
	 o2aKYSoDUMYVp4ipqEAHMzGCokKhUXW9s3HideFIjSUP+Jad7MtHG3GjYj1lbMr72P37G
	 tpfH2izzLiEcp7S7bjKXsPXWf+Ry8BM+K7enCPacH24GdvLLwhHB+AWhHqCvBRnseZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913803;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VZmeFhmgkauRVf0EWkarYXPUJ38QDOlu0cVFCORmmUE=;
	b=hsv+IkaGanI6J4ZPlyJniLs4SzW2BvhtJ+9DDfoSWRpVMF1X4iale3XiAVaetrW0cPrJ
	 GszzgDYAFdHtZwKGo2IJ1HmeajS5SQJACtKBNoO+ZhjBcqi6Oa3wZ+LEC/lnRdFfbN8bz
	 9EZkjvT/dxg3ks+vbdg38/DZhUFA0hHm3d1wkiqBaBkQibNcGQ71EHqCxZR92Dvxfui9g
	 6jJakbVKuYPf7uYcrm7ioooZ19NUPYXoGMXnl+SsWmlqFpSjMv5TRfcmXso3ly9hvLOuM
	 k9bSTUwlsZbpp4TEUr6ptefR3i6A5in+U/SRdihbZ/rXEmbyciiAvZ4YS5aedzaKKkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Nic+i13A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A661606A687;
	Thu, 10 Dec 2026 14:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Nic+i13A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F7771F0092B;
	Thu, 10 Dec 2026 14:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913802;
	bh=VZmeFhmgkauRVf0EWkarYXPUJ38QDOlu0cVFCORmmUE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Nic+i13ADJn9JuKdPuZdHZLNOLKxTTNdurqjp22meoZHflcpXzL+vbjbCa2iT3+uv
	 0dSNIalerO2xadJf9FmBS81T9zqVtH+DFKxIWyv/yxFhpvGvciqgsCbtbby9FSlUeb
	 NQji8jxNsd2A8jwmFoTUiLOHUJtCZjfLGU04fV3o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 041/592] fgraph: Do not mark index 0 in every shadow stack frame
Date: Thu, 10 Dec 2026 14:31:52 +0100
Message-ID: <20261210134033.377579722@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Breno Leitao <leitao@debian.org>

[ Upstream commit 65f42f1fa03829e0ab1473369461a7aabf525cb2 ]

We are seeing this warning on an arm64 host:

  WARNING: kernel/trace/fprobe.c:676 at fprobe_return+0x260/0x2c8, CPU#16: FuncSched/3281330
  Call trace:
   fprobe_return+0x260/0x2c8 (P)
   ftrace_return_to_handler+0x2bc/0x5a8
   return_to_handler+0x20/0x48
   futex_wait+0xa4/0x218
   do_futex+0xb4/0x1d0
   __arm64_sys_futex+0x15c/0x278

The theory is that function_graph_enter_regs() sets BIT(0) in the bitmap
of every frame, a leftover of an old tail-call check, while the return
path calls the retfunc of every set bit.

A reproducer on linux-next supports the theory. On a fresh boot, with no
other fgraph user yet:

  cd /sys/kernel/tracing
  echo 'f:fpexit vfs_read%return' >> dynamic_events
  echo 1 > events/fprobes/fpexit/enable	# fprobe_graph_ops: index 0
  echo vfs_write > set_ftrace_filter
  echo function_graph > current_tracer	# function_graph: index 1
  echo x > /dev/null			# WARN on vfs_write return

Removing the bit was agreed in the review of the series that added it
[0], but the line stayed. Drop it now.

[0] https://lore.kernel.org/all/20240527093436.7060d358a64cc2ea3213b07b@kernel.org/

Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261112-fgraph-bit0-v1-1-695ad14f4b1e@debian.org
Fixes: 7aa1eaef9f42 ("function_graph: Allow multiple users to attach to function graph")
Signed-off-by: Breno Leitao <leitao@debian.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/fgraph.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/kernel/trace/fgraph.c b/kernel/trace/fgraph.c
index d1c58280564e8..57a8c280bc967 100644
--- a/kernel/trace/fgraph.c
+++ b/kernel/trace/fgraph.c
@@ -666,11 +666,7 @@ int function_graph_enter(unsigned long ret, unsigned long func,
 	if (!bitmap)
 		goto out_ret;
 
-	/*
-	 * Since this function uses fgraph_idx = 0 as a tail-call checking
-	 * flag, set that bit always.
-	 */
-	set_bitmap(current, offset, bitmap | BIT(0));
+	set_bitmap(current, offset, bitmap);
 
 	return 0;
  out_ret:
-- 
2.53.0



