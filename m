Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380876;
	b=PVeD5rHvAkBmOgb2YMJCCFZ3pssATexk+D5bK28h25h6QRvQyldTvERDdtxfWsKf3fvc
	 m7c5AVjPd8sfjwgnE9i3JvMlqWOc8o4l+uH6l+8jCFLrVssPmD5/N+A7uhBPlMfu6h94a
	 RYOcI111LGjn4Sgv5xm3N42BHDpMNynwtO3w+EOEfI3FaY1n0G+plEk6Wtlq/TJQIlpZJ
	 TWWtpjCwoc7Xz/SeOpmjjfxhYnv388MAzeYvBwjTCIyaX9tFDC+QXI/x7AgjChh6RHpTw
	 iY72lVBqNjQyeDAPAF2pasdGDjoAXMyxVAohawPoLYX4KkTCloAsOYaMYnWUuW/ztTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380876;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SKwSVW0t15k+Rto//2x0HDy2o0sMvbrlisNn/AvAFYQ=;
	b=iKgVWvNNfopLoTUuvhGVb0sQgv1HMEsL+RyjVY/IUd3xdI9cvTj9/mM7qCn6izLmMX6Y
	 1ww2xpiPY8vZtVHIs9JBLFndrCmCv8peE58PC3Wd0F8U+ID/yhIWNygMpWhGGdzVvwXeY
	 41Rkj6T9OokgRNKVWY9hOktB37zv6tR3zjqF5tBep1hIKFIy1CcdldbQCd9AapfpA3iDk
	 7tG/PcrTcBxQQybDgZpnYVCaK1++EpEtcgSrQRWL/wsTkC/rzBno27+yXyMQI2FRHHtjZ
	 1pGXW2yNdsf5KRJyu4D7ODSFPYbq42SlYffy/nRlkA50+v3bFNu8ac3+UnJ0eD+QBmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e3EsAwDt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37CFA606A32D;
	Fri,  4 Dec 2026 10:41:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e3EsAwDt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6B331F000CE;
	Fri,  4 Dec 2026 10:41:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380876;
	bh=SKwSVW0t15k+Rto//2x0HDy2o0sMvbrlisNn/AvAFYQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e3EsAwDttSJmLOQWC6ZM3O9sX/NCn1et9OdzHDf0UQVgFN5mMCe+r5pSUO5kN8AP0
	 QEy1/+TGZ0d+tBA5zEGZlpdXPJI6eMuUgnmIeURyWPNhueShHSEC1kQmook7PrNq+Z
	 TRJGA0xQ6RFiLxE/+tYSa1J+P+aQDdZwHna7BozA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 7.3 462/742] fgraph: Do not mark index 0 in every shadow stack frame
Date: Fri,  4 Dec 2026 19:05:26 +0900
Message-ID: <20261204100647.433225519@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Breno Leitao <leitao@debian.org>

commit 65f42f1fa03829e0ab1473369461a7aabf525cb2 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/fgraph.c |    6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

--- a/kernel/trace/fgraph.c
+++ b/kernel/trace/fgraph.c
@@ -700,11 +700,7 @@ int function_graph_enter_regs(unsigned l
 	if (!bitmap)
 		goto out_ret;
 
-	/*
-	 * Since this function uses fgraph_idx = 0 as a tail-call checking
-	 * flag, set that bit always.
-	 */
-	set_bitmap(current, offset, bitmap | BIT(0));
+	set_bitmap(current, offset, bitmap);
 	ftrace_test_recursion_unlock(bit);
 	return 0;
  out_ret:


