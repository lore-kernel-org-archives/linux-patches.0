Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916205;
	b=sCNoPm5ytweHGx5zonENpbKw0/ZvldwcEM04kiqn4cTuT0ktTuAxYzSKZJ57TSXdHTZ9
	 1q8A638zCvrwJmtgLGp2ptV3M26TgoDATdb+b5m8QIFpr69MwAv5Ie4l+UAcgwRPfvpMQ
	 BQAfwkP4jPYvr1vEZodLHD44bh3NcMs+07/9FwUVV7L8VGB82tQ8/qP76GQpdiKHqSey6
	 j82wbSg0Hl4cGxTXbKsz2ZbUrNgNiv/f5C0Evymujx37CV4g8Bng0bn+RzdIIRML59qdF
	 5sxUMPveUPJFl9V4SF1TJzjhTk+gwnrgs0dLTnKjklfNiz0ZSXeMew0hlj/+4lfr+SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916205;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pgBhSXusZWzfhClnf9GyzVc3Li8JJPuZod/IIFZZYDY=;
	b=fpIW1Pszi6g/myres30NCEzvX30QOlJKBojIXVEAAhS6mS6B3ksPuh67qwnz9qNIM0rD
	 NVf7fv5BiRZmkDDhOB4fIQ1Ch/0gHUx9t5qDTMVc0eoLJVZxgbp4nLH5VYx1BKcm9ZhvM
	 BI/O9VxhltW8mWpWhVmCiOGzWrG257bGf1dk3b7FCnx7FiF4XWq4pamxanu31rrG6REKX
	 6LF7YuD/kmg6Nw+6aHLE/+8ToKv9esvKFjfSbWAiarZQjywXK9UIH+X7OEUg3TdDp1tt3
	 jNBL3JgiRtY8fK392A6h/58ifCz5RISVGgoKcb9jMO8k8/x+pEnrgFWYmbLPMbgGDYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="HZxhJ/yx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E11DF606A32D;
	Thu, 10 Dec 2026 15:23:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HZxhJ/yx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41FC81F00A04;
	Thu, 10 Dec 2026 15:23:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916204;
	bh=pgBhSXusZWzfhClnf9GyzVc3Li8JJPuZod/IIFZZYDY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HZxhJ/yxkdNNXmj1o12wT/XnxXaZCY8zFfhP4YlIN5bR84NqCpiu0YJ5DUD3nRP0X
	 KeepDzwDey8pbApcZVuEv34vQ5E/7UqhMlBWY+De7iu6ZCD8QttW4ytHgmfx/ZIGaz
	 fIdyProvr4MLujTBND3uQ1GQsIJpW8PMrgJW6wqQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 269/502] block: report the correct discard alignment in sysfs
Date: Thu, 10 Dec 2026 14:36:57 +0100
Message-ID: <20261210134030.327072039@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Retained the existing sprintf() call in disk_discard_alignment_show() in place of upstream’s sysfs_emit(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 block/genhd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/block/genhd.c b/block/genhd.c
index 596abf94cee52..d5cf889ecb870 100644
--- a/block/genhd.c
+++ b/block/genhd.c
@@ -1043,7 +1043,7 @@ static ssize_t disk_discard_alignment_show(struct device *dev,
 {
 	struct gendisk *disk = dev_to_disk(dev);
 
-	return sprintf(buf, "%d\n", bdev_alignment_offset(disk->part0));
+	return sprintf(buf, "%u\n", bdev_discard_alignment(disk->part0));
 }
 
 static ssize_t diskseq_show(struct device *dev,
-- 
2.53.0



