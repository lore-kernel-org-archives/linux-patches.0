Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911049;
	b=YNGm04JbEYX4XZ3jXrXb21KK9qB/9DbC5b2iaKo6/0Ytm3oGub3qe3clCWnngjIYBQCc
	 DK3vwq2Al8eQJ7sOz5GmeTMQXL93HIUPFlLcalV0H6UtlnfiX5uFYMmniayVh8FxfEoKe
	 MmJ3OKd07ZWO6osNoHXkm1VoW+Xv/Mb9Nh0aPQ9Y8WGXh1xN0PZvGhk8FPyBMXjG+RGsT
	 COdSurZuM9BahT/Gw/8WdsjxqKpu8EEsX4ZG3pr6mk2hV/O+fO6H8w1UTZ04k5qNZmYNV
	 UbXcoPoQH2lqw79u96mHJOmxVjC1tmf1gYEYZMikt7k2ts3QPXPAVEwgGsxPtIueqiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911049;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dXTko5N96KY+edRNk96A+E7deRSy+xSIba5LHzy4If8=;
	b=TSQNp4RJG7tbu06SbJIxU7FhxeANEGIeFfUEvt152emC9SG4dhyNsmQmCI8/P1ypDDHZ
	 mo3UdfuWKXHr1VqVi7bQUkP+t5o7AUmfxqMrfKJvbSqRkHC3OB7xyfknfjOsZgn0I640R
	 JF86LDgC6GQpVzSgqt2bkBb//61NIepDoZextAx6arX4MwTF/8Y+75urgYclR5zHr5yDt
	 DzjCS2F1RwClkjKlsdbBDClAIaigloFisBYQc0Ra46Yr9ZIBY6RsQ53A48hXLBosoo1nk
	 H6M6/WEuwyhtZ739l8ZmUd+o+5ehHtNXpn2aE9oYNVKSzdyxtq7Nxqy4VyGBm7se+DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z6u6CAeh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D30A606A31A;
	Thu, 10 Dec 2026 13:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z6u6CAeh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7228C1F00936;
	Thu, 10 Dec 2026 13:57:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911049;
	bh=dXTko5N96KY+edRNk96A+E7deRSy+xSIba5LHzy4If8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=z6u6CAehZfep8XdC5JbG6ad8KmMGijezpZvbPqttu562y5PX+m63mEHFomE509bJq
	 yVitSEtcO8ARXigVncIRCgKOF55KXDdfgINzpwotQ6tNpsJh46adX0/41xi8vKRAPz
	 eW7zpY1yJ0FQjulg1WWgTYc49ru1ST8uEo48GkNc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fengnan Chang <changfengnan@bytedance.com>,
	Christoph Hellwig <hch@lst.de>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 290/509] iomap: disable I/O polling when direct I/O must wait
Date: Thu, 10 Dec 2026 14:37:17 +0100
Message-ID: <20261210134031.035960928@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Fengnan Chang <changfengnan@bytedance.com>

[ Upstream commit a302736c8c0a9311280ee6b354eb10776bf68f2d ]

With IOMAP_DIO_FORCE_WAIT, __iomap_dio_rw() waits for the bios of an
asynchronous kiocb in the submission path. That wait does not poll, and
the caller, such as io_uring, cannot poll before __iomap_dio_rw()
returns.

Such writes usually do not poll, because a mapping that needs
completion work clears IOCB_HIPRI. But IOCB_HIPRI is only cleared once
that mapping is reached, and a bio for an earlier mapping may already
have been submitted as polled.

For example, an ext4 unaligned write that covers a written block
followed by an unwritten block needs sub-block zeroing, so ext4 passes
IOMAP_DIO_FORCE_WAIT. The bio for the written block is submitted as
polled, and the task then waits for it without polling. On a poll
queue the write stalls until the request times out; NVMe then reaps
the completion from its timeout handler, after 30 seconds by default.

Like synchronous kiocbs, do not poll the bios if the caller will wait
for them: clear IOCB_HIPRI before submitting any bio.

Reproduced with an io_uring IOPOLL write of 4 KiB at offset 2 KiB to
such an ext4 file on a null_blk device with poll queues: the write
failed with -ETIMEDOUT after the request timeout. With this change it
completes and reads back correctly.

Fixes: 9650b453a3d4 ("block: ignore RWF_HIPRI hint for sync dio")
Signed-off-by: Fengnan Chang <changfengnan@bytedance.com>
Link: https://patch.msgid.link/20261201034922.203226-1-changfengnan@bytedance.com
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/iomap/direct-io.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index 06566073a88c4..b0feb3bb8266a 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -733,6 +733,9 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 	dio->submit.iter = iter;
 	dio->submit.waiter = current;
 
+	if (wait_for_completion)
+		iocb->ki_flags &= ~IOCB_HIPRI;
+
 	if (iocb->ki_flags & IOCB_NOWAIT)
 		iomi.flags |= IOMAP_NOWAIT;
 
-- 
2.53.0



