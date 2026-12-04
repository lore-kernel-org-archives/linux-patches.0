Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379586;
	b=cnq/XtlYeKFkzFs54ClxbZH+x0JfxjENjClEMznXfVSTF5pjFba+veycc4mEiYDX30yL
	 ccYPueucbhPEUlopSrJbauALS+WvE6Rb0+t8DESvjjG7CZZw8ad/318d3BW9SoPcvRwoT
	 L9IAq4DCgJ0aZycp/9rwa3u+fgQuUjbnTX9RJisxWRvVNGKoHz4kUiMeu06yEgNvtsQaa
	 T2tqvBMB+XaYPrnHqxzRTw9OlSTETpxinW9VHltyD2tUjcCWJ5N6rU3n2/KwzVGSBCbLm
	 ItFj6Ycs0dzmqnYLauvUotpDGkQ9Uzhw9BDjzGnTXOZbcs4vKqD7XsR6T5f0SYcwxMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379586;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WHNzwXTORl25RffVZTJpJDrd6Csi1jSw+Vy88H5wtaU=;
	b=g5mnnwDqfO8xR1HGFuLyY0NzBRhhDvo2vd1+9diFR28XWh6dbJ/YemZ0QN8h98y9lADJ
	 A7UZVDwn82R9IdALTUwbet+aNAJGcrcD56Yin/XvAVgS/Hvrey4ldHPl5Id8M9HfD3DyR
	 HzmhygutAPB12/tfzd0KA52pIltLR/CKhU+jwHix98ykU/v9RlF/PyNw87WlOWebbOzUa
	 xHzDT9Ny77FUR9OJcIaEW4pIjYpM7/gCxnovn+rUvI9OWDXlxWindW0XKkNPdVw7QUB2T
	 6pl8ZkNW05Kmldxe4tcjDWKgYTEy75ppSR9w8bdWzNnTb/6hg7eWyoZ6+n2A1hHY24g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qiJPwkj3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47BC7606A330;
	Fri,  4 Dec 2026 10:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qiJPwkj3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B56151F000CE;
	Fri,  4 Dec 2026 10:19:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379586;
	bh=WHNzwXTORl25RffVZTJpJDrd6Csi1jSw+Vy88H5wtaU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qiJPwkj3Ro91Ef/7CGbH7qwzIbZM/BAQUFxqKPZUak/IhuEtKf8SW6Hv0MS/HlEjw
	 GikPdwaZf/4Ki0rIU6Fp9IQUiNXm8M9NCfLYG1Glqt2MwvUoAEIgwPEBc2zLnutt15
	 Q+IQJn1Nq5Mc7xHTL+GMPd7bmgyMH6NzioQMkZrg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0011/1059] Revert "SUNRPC: Convert unwrap_priv_data() to use xdr_stream"
Date: Fri,  4 Dec 2026 18:52:22 +0900
Message-ID: <20261204100644.304898141@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

This reverts commit 82cf21374fb7ee55b37be9afb6704ba0eeffb236.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/sunrpc/xdr.h        |  1 +
 net/sunrpc/auth_gss/svcauth_gss.c | 64 +++++++++++++++++++++----------
 net/sunrpc/xdr.c                  |  7 ++++
 3 files changed, 51 insertions(+), 21 deletions(-)

diff --git a/include/linux/sunrpc/xdr.h b/include/linux/sunrpc/xdr.h
index f7e2850c8638f..f84e2a1358e17 100644
--- a/include/linux/sunrpc/xdr.h
+++ b/include/linux/sunrpc/xdr.h
@@ -188,6 +188,7 @@ xdr_adjust_iovec(struct kvec *iov, __be32 *p)
 /*
  * XDR buffer helper functions
  */
+extern void xdr_shift_buf(struct xdr_buf *, size_t);
 extern void xdr_buf_from_iov(const struct kvec *, struct xdr_buf *);
 extern int xdr_buf_subsegment(const struct xdr_buf *, struct xdr_buf *, unsigned int, unsigned int);
 extern void xdr_buf_trim(struct xdr_buf *, unsigned int);
diff --git a/net/sunrpc/auth_gss/svcauth_gss.c b/net/sunrpc/auth_gss/svcauth_gss.c
index 3d417548dc508..64fba16d8afc1 100644
--- a/net/sunrpc/auth_gss/svcauth_gss.c
+++ b/net/sunrpc/auth_gss/svcauth_gss.c
@@ -978,6 +978,17 @@ total_buf_len(struct xdr_buf *buf)
 	return buf->head[0].iov_len + buf->page_len + buf->tail[0].iov_len;
 }
 
+static void
+fix_priv_head(struct xdr_buf *buf, int pad)
+{
+	if (buf->page_len == 0) {
+		/* We need to adjust head and buf->len in tandem in this
+		 * case to make svc_defer() work--it finds the original
+		 * buffer start using buf->len - buf->head[0].iov_len. */
+		buf->head[0].iov_len -= pad;
+	}
+}
+
 /*
  * RFC 2203, Section 5.3.2.3
  *
@@ -990,37 +1001,49 @@ total_buf_len(struct xdr_buf *buf)
  *		proc_req_arg_t arg;
  *	};
  */
-static noinline_for_stack int
-svcauth_gss_unwrap_priv(struct svc_rqst *rqstp, u32 seq, struct gss_ctx *ctx)
+static int
+svcauth_gss_unwrap_priv(struct svc_rqst *rqstp, struct xdr_buf *buf, u32 seq,
+			struct gss_ctx *ctx)
 {
-	struct xdr_stream *xdr = &rqstp->rq_arg_stream;
-	u32 len, maj_stat, seq_num, offset;
-	struct xdr_buf *buf = xdr->buf;
-	unsigned int saved_len;
+	u32 len, seq_num, maj_stat;
+	int pad, remaining_len, offset;
 
 	clear_bit(RQ_SPLICE_OK, &rqstp->rq_flags);
 
-	if (xdr_stream_decode_u32(xdr, &len) < 0)
-		goto unwrap_failed;
+	len = svc_getnl(&buf->head[0]);
 	if (rqstp->rq_deferred) {
 		/* Already decrypted last time through! The sequence number
 		 * check at out_seq is unnecessary but harmless: */
 		goto out_seq;
 	}
-	if (len > xdr_stream_remaining(xdr))
+	/* buf->len is the number of bytes from the original start of the
+	 * request to the end, where head[0].iov_len is just the bytes
+	 * not yet read from the head, so these two values are different: */
+	remaining_len = total_buf_len(buf);
+	if (len > remaining_len)
 		goto unwrap_failed;
-	offset = xdr_stream_pos(xdr);
-
-	saved_len = buf->len;
-	maj_stat = gss_unwrap(ctx, offset, offset + len, buf);
+	pad = remaining_len - len;
+	buf->len -= pad;
+	fix_priv_head(buf, pad);
+
+	maj_stat = gss_unwrap(ctx, 0, len, buf);
+	pad = len - buf->len;
+	/* The upper layers assume the buffer is aligned on 4-byte boundaries.
+	 * In the krb5p case, at least, the data ends up offset, so we need to
+	 * move it around. */
+	/* XXX: This is very inefficient.  It would be better to either do
+	 * this while we encrypt, or maybe in the receive code, if we can peak
+	 * ahead and work out the service and mechanism there. */
+	offset = xdr_pad_size(buf->head[0].iov_len);
+	if (offset) {
+		buf->buflen = RPCSVC_MAXPAYLOAD;
+		xdr_shift_buf(buf, offset);
+		fix_priv_head(buf, pad);
+	}
 	if (maj_stat != GSS_S_COMPLETE)
 		goto bad_unwrap;
-	xdr->nwords -= XDR_QUADLEN(saved_len - buf->len);
-
 out_seq:
-	/* gss_unwrap() decrypted the sequence number. */
-	if (xdr_stream_decode_u32(xdr, &seq_num) < 0)
-		goto unwrap_failed;
+	seq_num = svc_getnl(&buf->head[0]);
 	if (seq_num != seq)
 		goto bad_seqno;
 	return 0;
@@ -1656,9 +1679,8 @@ svcauth_gss_accept(struct svc_rqst *rqstp)
 			/* placeholders for length and seq. number: */
 			svc_putnl(resv, 0);
 			svc_putnl(resv, 0);
-			svcxdr_init_decode(rqstp);
-			if (svcauth_gss_unwrap_priv(rqstp, gc->gc_seq,
-						    rsci->mechctx))
+			if (svcauth_gss_unwrap_priv(rqstp, &rqstp->rq_arg,
+						    gc->gc_seq, rsci->mechctx))
 				goto garbage_args;
 			rqstp->rq_auth_slack = RPC_MAX_AUTH_SIZE * 2;
 			break;
diff --git a/net/sunrpc/xdr.c b/net/sunrpc/xdr.c
index 7c4e966a6aad2..612b1a5572ebc 100644
--- a/net/sunrpc/xdr.c
+++ b/net/sunrpc/xdr.c
@@ -863,6 +863,13 @@ static unsigned int xdr_shrink_pagelen(struct xdr_buf *buf, unsigned int len)
 	return shift;
 }
 
+void
+xdr_shift_buf(struct xdr_buf *buf, size_t len)
+{
+	xdr_shrink_bufhead(buf, buf->head->iov_len - len);
+}
+EXPORT_SYMBOL_GPL(xdr_shift_buf);
+
 /**
  * xdr_stream_pos - Return the current offset from the start of the xdr_stream
  * @xdr: pointer to struct xdr_stream
-- 
2.53.0



