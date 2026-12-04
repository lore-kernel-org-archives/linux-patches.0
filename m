Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388696;
	b=oFPuK9h6pEg12wbR3WdyMdHCssmomxtBLXTU/lC1HK6Rs+9kxxBhjQPByagwcI6p9VbI
	 tUn+1m9UnCcyFTCKTglsBo80Eze+IAkF4u26SVC8PWRUo9WMYkqcnKHtgwomS0m/WsCSE
	 z84UfGoXmLYOJ1o/ExieZGW6J/tfCiDtR0tBJq9G4Q9nl3sVrGNIHMfW7sEkwcKfNLtT0
	 2FPrnpmVcZd8uEUD9QY3Oo0KtNJ+Uh4aCN2x+lVeF+8fxanVm1KDVSV9MJWRCj1SOzjso
	 eJ1avBRKFdD66+Ak4O5BGW8SScVQywG/sI6wHoDPb5VEfjCKzV7itytFWeg2Vyym3WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388696;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7Wehq8np0kX3nAz8/6fD/U60y/47XecaBP0E0cllwFQ=;
	b=PJTK6Axr1SSHnjSqpjpXu6ISFTJU+RL416eFZPXyiml3uOjU4tawNYeRAvfFA1duMq+G
	 ckmQlDGLhz5AKGOubARRa0of8/qI+aKBDFXhqB4u2ChgtxsFYb4h89WpQhGyd2Vk7FBbt
	 j0ivaLjAF/PPEOTNWrlbIZNuhcKEKbvWvIYJf9xYMK5uPY4Fe+Yj2pAhv64Z9r7BH6a1r
	 LMyrcYQb16T1HyRf3m7E2XE8MGAv1XhAbOdbfLI82BCMB8aLNx/mfcssKO4/RYf9zMH9g
	 MK2usPl1WGIIxaliS0cgYvWnEZYCaOrIw2ZP3VbRfGZ4Jbvo2QvhLW5eBlCdxxyZLOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cXBtwhxf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA11606A32C;
	Fri,  4 Dec 2026 12:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cXBtwhxf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0AEB1F000C2;
	Fri,  4 Dec 2026 12:51:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388696;
	bh=7Wehq8np0kX3nAz8/6fD/U60y/47XecaBP0E0cllwFQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cXBtwhxf2dVQ1A2AJuQTP3gGTOnlc1gmckqgytZwgbgE1EBDuihz4ikmmVWR1BXzF
	 8mo0OWZbw/oDtsim1FQn1L1ANfCOwgzbwwQDuVeFJDKee4jTkOlX4Kq+tHJJl2+sMF
	 UsaGrtM202Z5PScwSIyklnmrH7EalyCV4PdEddV0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cheng Yongkang <teel4res@gmail.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0711/1059] fs/splice: clamp an over-reported write_iter result
Date: Fri,  4 Dec 2026 19:04:02 +0900
Message-ID: <20261204100702.394154404@linuxfoundation.org>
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

From: Cheng Yongkang <teel4res@gmail.com>

[ Upstream commit 2d956723e82cddae8ff8e9da99a666217b02065f ]

iter_file_splice_write() builds a bvec iterator of at most
sd.total_len - left bytes and passes it to ->write_iter().  It then
subtracts the returned length from sd.total_len and walks the pipe
buffers by that length.  A ->write_iter() implementation that reports
more bytes than the iterator held makes sd.total_len underflow and the
dismissal loop advance pipe->tail past pipe->head, releasing a zeroed
pipe buffer:

  Splice Exceeded! ret=7 tot=1 left=0
  Oops: general protection fault
  RIP: 0010:iter_file_splice_write+0xb6f/0x1170

Commit a3de58b12ce0 ("netfs: Fix unbuffered write error handling")
added the warning for this condition but only reports it.  Clamp the
return value to the size of the iterator that was actually handed to
->write_iter(), so the pipe accounting stays consistent even when a
producer violates the iterator contract.

Fixes: 8d0207652cbe ("->splice_write() via ->write_iter()")
Cc: stable@vger.kernel.org
Signed-off-by: Cheng Yongkang <teel4res@gmail.com>
Link: https://patch.msgid.link/179328314072.648427.13388575162083843840@gmail.com
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
[ sashal: adapted the splice write path to the older vfs_iter_write() call instead of the kiocb-based write_iter, so the clamp is applied after that call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/splice.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/splice.c b/fs/splice.c
index 26824470af974..0141a847aca65 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -686,6 +686,12 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 		ret = vfs_iter_write(out, &from, &sd.pos, 0);
 		if (ret <= 0)
 			break;
+		if (unlikely(ret > sd.total_len - left)) {
+			WARN_ONCE(1,
+				  "Splice Exceeded! ret=%zd tot=%zu left=%zu\n",
+				  ret, sd.total_len, left);
+			ret = sd.total_len - left;
+		}
 
 		sd.num_spliced += ret;
 		sd.total_len -= ret;
-- 
2.53.0



