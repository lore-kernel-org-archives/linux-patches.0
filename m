Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379284;
	b=qN93gmg3Ib+k14+LJ3rhp/zcJy8cuIpzy/rAnm2BQZHpjBw8q9ooIKHhtgA5KhlhWtGb
	 zU3L8DDjBF0aBg0ZhoO7hImyqA48d1U33xhPb8CMSxVgZUNVtRki+MRQpsaBA7gYE0njG
	 R4b6DmrLoLlXygn9OtmNZT6oLW8Aohph3kB5hoT7quhkNdcDbcsqsYVBU7QPs8ncZDuaf
	 7F8zxFh+vR9Depk0ozjfcnJ+PFh/gbGJ4VuzKgt9jApb9/gSw51CBT4i+/XRe0AW1ofph
	 nOL/28DlFQAAHZkMGiLj5xpST7KF7S7CJA4ZYbwfrK4/ycBUtO1hYIRa/bZdLUP3s4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379284;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yRzoUzfvhZReAeykpK1Jz6E0zeNUA8958gEU668n9QU=;
	b=WzlWcU06H9q1mfj7SLDk1KUSi3l26xXIEaBt81TfhVsnmlyyNq8nQzNPpGqzHk4sl+Gw
	 vg3wsTMF9L4bnJGroimUFGxnPPfCnh0ZEm8odmdXpmCrnbN597aNUMG5ZdZNx2OPffHCO
	 VmPN16ggkCJ+iafn+qvagX+gl9pQt/qNGLOah+xiCBqMmAlC4UxclanTtX6LiQVzSRHlb
	 NBvr6cQy29EdE9ysVfI+bJCF58zT5ta1UAWbMhzjwOek9PVnNyEAx9dmipj5WCkDYEbio
	 EgQYgeFq7WcawO7W1+hVV31Jp2jkBBfxScfo+4SsD6w10rQHeYI8POf+IVL16kCjw3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q1IXq0xB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50082606A32C;
	Fri,  4 Dec 2026 10:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q1IXq0xB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B99541F000CE;
	Fri,  4 Dec 2026 10:14:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379284;
	bh=yRzoUzfvhZReAeykpK1Jz6E0zeNUA8958gEU668n9QU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=q1IXq0xB/FL5EhjCUi0THj3vqErifAWaEVl1zlAIjHBKaTEP6OJiEIwmh2lJrmGSE
	 8BPPxaL7HLmAnSp7XjO5CPcuXW3DdLBHv9B1SmgmjvG48q6hlViL7V89HiijstX/su
	 DN96+NvSyp7v/dw4j6kZpEbBs0SwlWxmWtUNIPX4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 018/742] buffer: Document mmb_mark_buffer_dirty()
Date: Fri,  4 Dec 2026 18:58:02 +0900
Message-ID: <20261204100635.524906764@linuxfoundation.org>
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

From: Matthew Wilcox (Oracle) <willy@infradead.org>

[ Upstream commit 6c8b7651d06f635fe3d8789eda493eda3b4d13ef ]

Add kernel-doc for mmb_mark_buffer_dirty().

Signed-off-by: Matthew Wilcox (Oracle) <willy@infradead.org>
Link: https://patch.msgid.link/20260828205429.3678204-5-willy@infradead.org
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Stable-dep-of: d4fdde3257a5 ("fs: set I_METADATA_WRITEBACK in mmb_mark_buffer_dirty()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/buffer.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/buffer.c b/fs/buffer.c
index ed966fa73b1ba..30e7f2cc2386f 100644
--- a/fs/buffer.c
+++ b/fs/buffer.c
@@ -618,6 +618,14 @@ void write_boundary_block(struct block_device *bdev,
 	}
 }
 
+/**
+ * mmb_mark_buffer_dirty - Mark a metadata buffer dirty.
+ * @bh: The buffer to mark dirty.
+ * @mmb: The list of buffers to add the buffer to.
+ *
+ * Mark the buffer dirty and add it to the list if it is not already on
+ * a list.
+ */
 void mmb_mark_buffer_dirty(struct buffer_head *bh,
 			   struct mapping_metadata_bhs *mmb)
 {
-- 
2.53.0



