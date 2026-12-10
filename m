Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910717;
	b=AA9HXm4yGnvh9PGEQ3mUbMXufxCpqtSLUBfXi/ZGhEh0LYlUb0XHdoxA20rAupuEOS+U
	 6DHZSJ220d+T4WnGOml4r2SnzIHYeA6Lm2HHJALwAD7RJz46O3sXiDTmfFxGxF0Zr+wlr
	 5KqD7ZQ89j6K/5L8OuWaVKhK2JZmfABxISIkwG8CgQcH/LgkZRErNO74e/MqS7ql4x3Gv
	 wBrHVkj3NfJVECNSKlnkv8idIGRoDet3ABvpEpejIJtrW49FX4cXT1gsoRuheC61w8mSb
	 K0zrHt4ZOC7q6JQ+8Ew34pFsbmHV8aX0nRQUVCG0JT7VU0I4lS4tbLJzlLkSzxDVDfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910717;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kYotNVJiepI6xqoX0W/j3sDvc9uIgyYnAwYY45CnrWg=;
	b=M9tTB+CvM5W2m/PLyJIbHjDSFPRJRAIAV+RxNf/WS6LAKtsLUrQgEcR2Pe0q6Va6Bc52
	 9pOC8QAbHhSD0K/e6EbSi/HmJ85w/3RMebmFOn1Md+ZF7X0NrjZYjs5M4eNdVuJU9yyXP
	 /qAntNLvbS2QSa0U9H9IfSUuv33+WyyC4FF3A5BrKRTJl7tHjCdFZfVXk7x9SOpzXQ3FL
	 MeeB1M4KdG3Vls2/Iydu/jWFAYT6E3Lll0CDvjVSHwyy6hujBmq9IezWcyyHL1baNpGOC
	 z5X2gezZ6K6BzOZqZ+y+F8w7QSAet9JuVC8qo9fQIkOZ3s7HMhkgwDdA//pmLJSKTvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WOEfV9Mp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CED2606A31A;
	Thu, 10 Dec 2026 13:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WOEfV9Mp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C40871F0092B;
	Thu, 10 Dec 2026 13:51:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910717;
	bh=kYotNVJiepI6xqoX0W/j3sDvc9uIgyYnAwYY45CnrWg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WOEfV9MpYtuaueKX0rea//xN0R798LWSw0i3Kg5ElCP4TDDBh05dK0BDlFwn8db4V
	 mrBlhZlI8Fk1Vl9Z+anMjeiGDMM/zuHOuNpDmWi0blrq7al1Sy0pgwSH2Slu32NV7H
	 lun+Swe1XZUZvZdaMHHIrxbjGseelnXTDYL8h7k4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Naohiro Aota <naohiro.aota@wdc.com>,
	Yifan Feng <evanfengff@gmail.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 213/509] btrfs: tests: zoned: fix NULL check of the active bitmap
Date: Thu, 10 Dec 2026 14:36:00 +0100
Message-ID: <20261210134029.014790735@linuxfoundation.org>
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

From: Yifan Feng <evanfengff@gmail.com>

[ Upstream commit cde01af6605bad329823b4f073ba3076ff82dec2 ]

test_load_zone_info() allocates the active bitmap with bitmap_zalloc()
but then tests zone_info, which was already checked a few lines above.
A failed allocation is not detected, and the NULL bitmap is then used
by __set_bit() and by btrfs_load_block_group_by_raid_type().

Check the active bitmap instead.

Fixes: 1ba19a6ea9f2 ("btrfs: tests: zoned: add tests cases for zoned code")
Reviewed-by: Qu Wenruo <wqu@suse.com>
Reviewed-by: Naohiro Aota <naohiro.aota@wdc.com>
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/tests/zoned-tests.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/btrfs/tests/zoned-tests.c b/fs/btrfs/tests/zoned-tests.c
index 2bc3b14baa410..bb99692104442 100644
--- a/fs/btrfs/tests/zoned-tests.c
+++ b/fs/btrfs/tests/zoned-tests.c
@@ -65,7 +65,7 @@ static int test_load_zone_info(struct btrfs_fs_info *fs_info,
 	}
 
 	active = bitmap_zalloc(test->num_stripes, GFP_KERNEL);
-	if (!zone_info) {
+	if (!active) {
 		test_err("cannot allocate active bitmap");
 		return -ENOMEM;
 	}
-- 
2.53.0



