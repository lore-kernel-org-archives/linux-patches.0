Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387019;
	b=4mzspfNC9OUTusAoOUcqqR28BGX0sTy5mMsYr+7ZGzFW+QWqO4xz8GtzzJIyProSrCd6
	 kBh0euu6hYx/ClfjHeO+3N1az5LpPRn+uphtJpbOr6WAcWKcOz6sVmeyjCM53CqKZoeLD
	 3XQbu33UlGrMMO5vtlBrbyBcPTlvtB1h0q3i9L9Jo/GcBPWuuFxBrbIyoSkeifOI6fJsT
	 EJ34K+lV5S5Bu4DW0VAdPxQ9PA6oTztkjJHvEmXHdY8G5kwckqv+icNnUykD0k//RgEZC
	 uZpleSLaToUuMxB1kfLK100ucmULyiYEYreIuEX9snz6VvM3TYADMqtAwVVdzRTqJtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387019;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+3sDC7nBR+lcOnGs0eQVSMYolzoU8klhsBTmVbnprP0=;
	b=zdWoSp+r0P3N47DmE98s4vz9o4ugD5crfFffMFJEr9C7kg55vd7XXxRDdJFVy/d572Qw
	 JpVe5mTle7UR7UUK+8GnXUzTnZv7znQaqvW7MZAcacIYD5Ow8tcGwail68wjlNptSxVf5
	 0zwlpfaYSqWd1wW5kymPu9JtTAiVmEVr07iBekM/ETwnBJCfMZQM35ERF1KqCpfaCTYYt
	 v+UoMTUE9yKLWsNFPyf2pqnu0CAiNvvtO7QYhf0/e//mo+qmUQhDhG+B2bHOeKQ0OokA+
	 QfUI/R09z1ZyxNvReNA2DWyWljtJfS9w5U6FbJhQ72giV5B5qm+COzDNRLrI5kLfSMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PE5avfLN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A3D606A330;
	Fri,  4 Dec 2026 12:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PE5avfLN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 862AE1F000CE;
	Fri,  4 Dec 2026 12:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387019;
	bh=+3sDC7nBR+lcOnGs0eQVSMYolzoU8klhsBTmVbnprP0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PE5avfLNdmIsEYdc3yHmMYFPl2HmCm7E1zRbtfFfJ5cpaSax672bMhiHTc9T/0bER
	 9ESfqJiDfFzh5FNFv6LYL4ddj0qA9uoZBJt1GWaIb5kLoKJAPwikyRG4d/CV99CeGS
	 M1eQO1fEI8bWU6LHAwE3Mg1m71ctYpxjIZ3NRSIg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zizhi Wo <wozizhi@huawei.com>,
	Christoph Hellwig <hch@lst.de>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0098/1059] block: partitions: reject GPT entries with starting_lba > ending_lba
Date: Fri,  4 Dec 2026 18:53:49 +0900
Message-ID: <20261204100646.656494934@linuxfoundation.org>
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

From: Zizhi Wo <wozizhi@huawei.com>

[ Upstream commit 7e3801d12ebabaa3db6e2685ccc80b6e6f6d1ff7 ]

A GPT entry whose starting_lba is greater than its ending_lba is accepted,
and the kernel creates a partition with a bogus size. The bogus sector
count defeats the end-of-device check, so I/O through that partition is not
confined to it and can access sectors outside the partition on the same
disk.

is_pte_valid() only rejects an entry when its type is NULL or when
starting_lba or ending_lba is greater than lastlba; it never checks that
starting_lba <= ending_lba. For a reversed entry both field checks still
pass, but efi_partition() computes size = ending_lba - starting_lba + 1 in
u64, which underflows to a huge value. That value also wraps in the
end-of-device check in blk_add_partition() (from + size) and does not fit
the signed i_size, which turns negative.

Reject entries with starting_lba > ending_lba in is_pte_valid(), matching
the head-level check against last_usable_lba < first_usable_lba.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Zizhi Wo <wozizhi@huawei.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Link: https://patch.msgid.link/20261102080442.3775061-1-wozizhi@huaweicloud.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 block/partitions/efi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/block/partitions/efi.c b/block/partitions/efi.c
index 7acba66eed481..d88321f6400ab 100644
--- a/block/partitions/efi.c
+++ b/block/partitions/efi.c
@@ -461,6 +461,7 @@ static inline int
 is_pte_valid(const gpt_entry *pte, const u64 lastlba)
 {
 	if ((!efi_guidcmp(pte->partition_type_guid, NULL_GUID)) ||
+	    le64_to_cpu(pte->starting_lba) > le64_to_cpu(pte->ending_lba) ||
 	    le64_to_cpu(pte->starting_lba) > lastlba         ||
 	    le64_to_cpu(pte->ending_lba)   > lastlba)
 		return 0;
-- 
2.53.0



