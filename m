Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868584;
	b=ImA1d+Q8g/zdh4vrFgpa+Z7AUaco+vCp1HTKBMqdbfcRaShxTKfwX7TwxXh5sxZJ3rUv
	 8/kaPxXKnp20IxVeMnmCkOz83PkBd2v/IMQjv5gK3loUpH/PgSHJpmaT+HspvVdmjHh1q
	 U416zEskkc4RFLLFd+/u+hCjJzMOOIQCkuepZMf2XgGjhi/uPfg+WmpmvW4igt+oLf4ow
	 g2pj954D8J/PeXlrion8Ur/YdExfDjMQw37wz62swF+zRb0m4f1RvAl21KQ8juHbe/xix
	 WvE+Ur8E2N02zoGKypv2Bk3RJ9V64qtpv2LD2UhpdORhDone9a9P5XsHN+j6Wfadfig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868584;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zaQO3f3dwlOixAwG8kW45eKXSMR5xpaBAHPbsTvWlHE=;
	b=x04KEz4zQ9co2zCYmBXOJoihKOD9PJizUAvuhZesSHaubcDl6R30ZBsh7eTdUDTLKk/T
	 tlivEveFSC3SrIxqMXoQOH/rMpbQa2XC9cHbbdJPYnHPPfVm7FeYF79Waq89LCBDUEg+N
	 NwAdpQlVx43t6TSuFUxucDZqfo095Ibywf932C2jW65u7B6NGF1Fn2qakU6cy77SDxYwg
	 s9L5Z6sJpTm2/3EWUCeHvb9wDSXOvKhSWe19Z+48Vw0nAyRajctf8TPR6jOMdhRCp25b8
	 l51yw7dpbxCVcdKeC3PMIumKpHrB+T2HX7rvsUPcvuuBag4R82I11rkuzY3jhNAsCJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ecNR5fNh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE6F0606A31A;
	Mon, 21 Dec 2026 15:56:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ecNR5fNh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D4D01F000D9;
	Mon, 21 Dec 2026 15:56:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868583;
	bh=zaQO3f3dwlOixAwG8kW45eKXSMR5xpaBAHPbsTvWlHE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ecNR5fNhEvlOfHEdIouSFia6I9pe5oEIyZ+jTG6gjUKRoMpX5zcybIupTpdAmmJbs
	 J45I49FENBBmofJ06QxJASlguB0CF40nnRRl+yUQL+oi1hS54HyhJu6YZfM7KPVpeV
	 2fgkeguOlNg/A6QN1NZ5jtFCmkICsX0e+G6A62P0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zizhen Liu <pointerliu@126.com>,
	Christoph Hellwig <hch@lst.de>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 7.3 055/359] iomap: dont read iocb->ki_pos after queueing a simple direct read
Date: Mon, 21 Dec 2026 16:49:15 +0100
Message-ID: <20261221155107.290723685@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Zizhen Liu <pointerliu@126.com>

commit d37b09996f60793945cba3e267082537c04b639a upstream.

__iomap_dio_read_simple() should not access iocb after calling submit_bio()
on an asynchronous direct read because the simple direct I/O path holds no
submitter reference on the kiocb.

Currently, __iomap_dio_read_simple() calls submit_bio(bio) and then reads
iocb->ki_pos for trace_iomap_dio_rw_queued(), introduced by
commit 335d4b6201ac ("iomap: decouple simple direct I/O reads from
iomap_dio_rw") replacing iomi->pos with iocb->ki_pos. Once submit_bio()
is called, iomap_dio_simple_end_io() owns the kiocb and invokes
iocb->ki_complete(), where asynchronous in-kernel callers such as the LIO
fileio backend free the object embedding iocb, resulting in a slab
use-after-free read when the tracepoint is enabled. This is the same
bug class fixed in commit a63f17c4caca ("ext4: don't use the kiocb
after a direct read was queued").

Pass iomi->pos instead of iocb->ki_pos to trace_iomap_dio_rw_queued() so
iocb is not touched after submit_bio().

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research, and verified in QEMU on mainline v7.4-rc6.

Fixes: 335d4b6201ac ("iomap: decouple simple direct I/O reads from iomap_dio_rw")
Cc: stable@vger.kernel.org
Signed-off-by: Zizhen Liu <pointerliu@126.com>
Link: https://patch.msgid.link/20261212125131.1483327-1-pointerliu@126.com
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/iomap/direct-io.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -1076,7 +1076,7 @@ ssize_t __iomap_dio_read_simple(struct k
 	}
 	bio->bi_end_io = iomap_dio_simple_end_io;
 	submit_bio(bio);
-	trace_iomap_dio_rw_queued(iomi->inode, iocb->ki_pos, iomi->len);
+	trace_iomap_dio_rw_queued(iomi->inode, iomi->pos, iomi->len);
 	return -EIOCBQUEUED;
 
 out_bio_release_pages:


