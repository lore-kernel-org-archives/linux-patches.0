Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911786;
	b=kgfkGdY8jAKM8HhCNJT1M6AgiBCVHxXxf7QdtzF2J2vVPCRq1vEV+bTSuLKuQLjf/kSt
	 OXnhIBYp7SzDXATvW4Ltjo1FjFFVkuJiRGwmBzlMXqgzJQnr8wtd/1fXLoo1tMuxlLh2z
	 i4zRkG3YbOyQEXVc2M9RXDcPKsBnBFhMykYc7Xg/gcqit3kpX+2RBvVogOvKIwTX3bYkw
	 MHpfqrqMTDX8qVu/KxAdSKHFzNaOuEs2gA/ykgMjJm19VaGSCrroLIxcSQCMVU6xaTLAy
	 6JyTwY9pMeL3vn9lObisCA+9CbyzBw2cq9qwGHYX/LBG8XSwaBhMXNN/ERuvVQyPgKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911786;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SEhYZM9OssIRtGgHWfEFfQ5XNE0YeXGq6cQau1A54FE=;
	b=ricRqJfa8z6aRxLrOIHDrXARTWPLuSDDjLn8soNRgUwzcAExUZT+BuMQojP68FT0pMXJ
	 rlIyQ1pP/j2mG4hu6st3fyG0PxbEnkduPTlv0Hi6ioTv2O/sJZcw+VW6JjNQNX5uhqlSx
	 BKyLxCmVAwlVDYfvbrS3Ezszx/mi0VIItM2p/QmiLiRH2WfxH7V7IvBvVUAWKmNM7CiCL
	 kgIsiP/hTUrzPR97I+VGErxCSup7jJWJ2eqCmh5ETG6gNby1e/611B6zkvl//mFbTnzJ4
	 zhfLdJC1bh4VWFibQz730kmziDyNl1qA/iMJFDMF9KIJ6MHv9RZBgEXmMcADv6/lp8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v5Kkrk7o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5817E606A327;
	Thu, 10 Dec 2026 14:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v5Kkrk7o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 362571F0092B;
	Thu, 10 Dec 2026 14:09:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911785;
	bh=SEhYZM9OssIRtGgHWfEFfQ5XNE0YeXGq6cQau1A54FE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v5Kkrk7omWg8KeT+muUJw/7qaWqGgQ7Ht5QgWDAl5rj2hvOM6nxAJcaJtqakkZT2z
	 tFd8t4ujv3xRP+IVNM/Fgu3GworbAn1KlYNz9WpWD/byMRN2zp7wAryKNiqwcMa6sC
	 EHL0CnbqaQapsggWcFLQmpBVkIsTnuGQhgJrJElc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.18 082/588] nvmet: fix the CSTS state iteration in debugfs
Date: Thu, 10 Dec 2026 14:32:34 +0100
Message-ID: <20261210134034.195765026@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit ba1fef1c8d050bf4252dcf55ad830e9cfbccfa22 upstream.

nvmet_ctrl_state_show() uses the size of a sparse name array as a
bit count.  Its last index is NVME_CSTS_PP (BIT(5)), so the loop has
33 iterations and evaluates BIT(32).  This exceeds the width of an
unsigned long on 32-bit systems.  With GCC on x86 this can make a
normal ready status print "ready|ready".

Iterate over the 32 bits of csts instead.  Check the name array bounds
before indexing it and print unknown bits as unsigned values.  The
out-of-bounds lookup requires a reserved status bit; the current target
code does not set those bits.

Fixes: 107a23185d99 ("objtool, nvmet: Fix out-of-bounds stack access in nvmet_ctrl_state_show()")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/target/debugfs.c |    9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

--- a/drivers/nvme/target/debugfs.c
+++ b/drivers/nvme/target/debugfs.c
@@ -78,18 +78,19 @@ static int nvmet_ctrl_state_show(struct
 	bool sep = false;
 	int i;
 
-	for (i = 0; i < ARRAY_SIZE(csts_state_names); i++) {
-		int state = BIT(i);
+	for (i = 0; i < BITS_PER_TYPE(u32); i++) {
+		u32 state = BIT(i);
 
 		if (!(ctrl->csts & state))
 			continue;
 		if (sep)
 			seq_puts(m, "|");
 		sep = true;
-		if (csts_state_names[state])
+		if (state < ARRAY_SIZE(csts_state_names) &&
+		    csts_state_names[state])
 			seq_puts(m, csts_state_names[state]);
 		else
-			seq_printf(m, "%d", state);
+			seq_printf(m, "%u", state);
 	}
 	if (sep)
 		seq_printf(m, "\n");


