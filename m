Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917567;
	b=mIGCPgxpnrRYNDMYUGotrtrbPi9bn+ZOJctCZFPrj1Uqys+dGZMfml4SaPDTp0KxhOkg
	 aNsgnBvKtPcEL+6d0d1HfXUdLqYDVUgn04AO8AjbYMGAHvfDFF7IvXmxFpIfeA88CdkiG
	 j7ywBxvPMfR28zpd8f620cqjYEICvOvhxf35yxTmzgJt9uaA6HdW77LS5ORiClxD/424n
	 2QsHF1xaC7t7wHyKQfufxUTTTmc7L4yF4tWkAUpK96LFZWyr1A+UeQ4QBlkP25HSC05Pa
	 8vZXMfrb3woOC770wxduoWAZsWWiTG5d/sRS9VY6EEOUbuQvupJNHtaDEXPlFJ1MFeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917567;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dhKeyh24vi/7GFdpzsO3POaOsGwMmOZTCboloIq0NOM=;
	b=ETOj3BeP+SRXsGpTpgF+3ZocqSrz8Qp56NLpIMfykFe80e3Nd4plhltS+PxzaJ/Abgpy
	 dOZk8Lb/jdW/9ufLR0rbEre0tWqz0USJgqxeiaPTLjY8/fZXxA4DDn06kpr97yONncH0m
	 eUo4am/FoI7YzM4RU2tBezFbao2leTVnnd48qcTkuVfPclGDmBakwIAMOraPk/yFJRLfa
	 dFH9bO808yeKy7rQVvJnQ0337VtNqi6OggAe2mysq7r1Zo2ya+9Vs8EOR0RQcfsHLnkKz
	 yhtc0xO7175T48UOkmzvfS2ojkH+1YAU3cAAm8aP73E6CItxpf8LUsFAk84uJ43kGIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0r53PUV9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0180F606A31A;
	Thu, 10 Dec 2026 15:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0r53PUV9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56B381F00936;
	Thu, 10 Dec 2026 15:46:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917566;
	bh=dhKeyh24vi/7GFdpzsO3POaOsGwMmOZTCboloIq0NOM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0r53PUV9hVSsSdT/VJ8X7dyd6jbcErBK6RaPpAVu20QBwpbyoprJuN8K+3Zt0XDr1
	 D3YRQWhNN5asiRwBsO5Dq4ZBmuQPDMvRP38eaApxgM5WtFyhPI0wXXmXzqgd0FBBtK
	 hsVqDSDLaxlrU2XETwkwdk788EmrOXWvPHuVG8R8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 227/443] block: report the correct discard alignment in sysfs
Date: Thu, 10 Dec 2026 14:37:10 +0100
Message-ID: <20261210134026.174586343@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Avi Weiss <thnkslprpt@gmail.com>

[ Upstream commit 2516f0413f8704a7370ef8a2eeae26c9bc438978 ]

disk_discard_alignment_show() reports the physical I/O alignment offset
instead of the discard alignment. Devices can specify these offsets
independently, so the discard_alignment sysfs attribute can report the
wrong value.

Use bdev_discard_alignment() for the whole-disk attribute, as is already
done for partitions.

Fixes: 4e1462ffe899 ("block: remove queue_discard_alignment")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Link: https://patch.msgid.link/20261031102023.3644494-2-thnkslprpt@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[ sashal: Replaced sysfs_emit() with sprintf() in disk_discard_alignment_show() because this tree's version of the function uses sprintf(), which was the only source of the context mismatch. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 block/genhd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/block/genhd.c b/block/genhd.c
index f06195e53571c..f688578d4f4b0 100644
--- a/block/genhd.c
+++ b/block/genhd.c
@@ -1077,7 +1077,7 @@ static ssize_t disk_discard_alignment_show(struct device *dev,
 {
 	struct gendisk *disk = dev_to_disk(dev);
 
-	return sprintf(buf, "%d\n", bdev_alignment_offset(disk->part0));
+	return sprintf(buf, "%u\n", bdev_discard_alignment(disk->part0));
 }
 
 static ssize_t diskseq_show(struct device *dev,
-- 
2.53.0



