Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443980;
	b=0j+AQXDtSnTgWO3OeRY9kV9fyRhVFr+R9829Fk54TmNXcAcVPJl14v8mmAsF+N93oeFp
	 A4z/i/9L5C4pR+nQEhN/td9i6z0c8uSYNRuYM8w1V9tOD22f/SnbvGY0ondxwrrd3uJ3b
	 sKMBCQYmoGQnwvYmUwuZ6ZcXvJasFDnNwToiL9gvIFiTnP7gbLSjOCc53P1DeodtKNbCO
	 CMbxsD3sO5mf4zvtoKJT6VEmIq4VvMBbgsq+f+oGbaLWgQi8guuLPGroBB5I86v/Yeqya
	 /sAPkoUGjZy3+HHksa79kZH+4XF+qFNMbavGDFtbX9I6ac0Js0bYczpa9BnC1RhWjAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443980;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MlJrgO1KjYcar2+xKFxjaKfRW917CwpEvux5u/+onl8=;
	b=p4T1c3V5thcth7n0/0jIOzvhAt+ZcH1Zup4oaWXFjM2s74P3LiyVOi+RopWzraD0dKSx
	 Ku7YVcOS8dYEqJToll/fs16EpoIS3ex/dtCA4HXSY2wLhd63MgolCHTX7XpvFtfEP63pb
	 W8wEHeK3APZxLlwadCjHWaa2sokAhbLUMwMzBg9+LuK4OXSeLwAWtC3FUomWaFRNtpdOl
	 +UKrHSRFcZKIBu2pVHe1jLeq8/+rITR1Mue7r9CNQq2wnVRx3q8cTRWCfH8nr67GbsWcN
	 JTtt9xchBodm9Y/y9buVEq78Sj3eOtqSn20GjYiz+RC5z3kkT0imVAvskwA3QYuKv8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SYUelzu1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D35C606A326;
	Wed, 16 Dec 2026 17:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SYUelzu1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C915A1F00936;
	Wed, 16 Dec 2026 17:59:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443980;
	bh=MlJrgO1KjYcar2+xKFxjaKfRW917CwpEvux5u/+onl8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SYUelzu16qHgvTAi02XmZtMbJlIzMpCAYHROZH8Tnyzw+diW7WXx7RvPliwMmD4Bs
	 BHxOgNfJ3ZJaLaUH9JQJUol2hINX3Xv0U7UQAP0yel5f8xU1Jo1EXvm35inoOKI8x1
	 AWO9eNuTIogufvXsM42VbltnVZ+xCdDD3qhzdILg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.6 580/631] nvme: bound the reservation report retry loop
Date: Wed, 16 Dec 2026 15:52:36 +0100
Message-ID: <20261216145309.629474221@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit e02b31c13e4e19e41daee4920f427b3800b7f28d upstream.

nvme_pr_read_reservation() first reads the reservation status header to
learn the number of registrants, allocates a buffer of that size, and
then reads the full status.  If the registrant count changed in between,
it frees the buffer and jumps back to get_num_regs.  There is no limit on
the number of retries:

	if (num_regs != get_unaligned_le16(&rse->regctl)) {
		kfree(rse);
		goto get_num_regs;
	}

The count comes from the controller and a target that keeps flipping it
(possible for a malicious NVMe-oF target) makes the ioctl loop forever.
Each iteration issues two Reservation Report commands and allocates up
to struct_size(..., 65535) bytes, and the calling process ends up in an
uninterruptible loop that cannot be killed.  Daemons that issue this
ioctl, such as cluster lock managers, get stuck with it.

Allow the retry only a few times and report -EAGAIN when the controller
still does not provide a consistent report.

Fixes: 28c97ba38ff9 ("nvme: Add pr_ops read_reservation support")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/host/pr.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/nvme/host/pr.c
+++ b/drivers/nvme/host/pr.c
@@ -255,7 +255,7 @@ static int nvme_pr_read_reservation(stru
 		struct pr_held_reservation *resv)
 {
 	struct nvme_reservation_status_ext tmp_rse, *rse;
-	int ret, i, num_regs;
+	int ret, i, num_regs, retries = 0;
 	u32 rse_len;
 	bool eds;
 
@@ -285,6 +285,8 @@ get_num_regs:
 
 	if (num_regs != get_unaligned_le16(&rse->regctl)) {
 		kfree(rse);
+		if (++retries >= 3)
+			return -EAGAIN;
 		goto get_num_regs;
 	}
 


