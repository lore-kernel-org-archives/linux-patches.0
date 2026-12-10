Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914856;
	b=Oo58sii9Z6akwymKpqi/V0dQbyrVIvvIAt3FqzPYNQIiSlfj3DcX+Jaju+I793HsXkCy
	 jHcPaKgQ38QwOS0F0KjSbEHFsa+u85F01OCMzLTfZCSeT7lUMH7vgW/iAnuDtzochC9P5
	 /ASEv0BJPSD8LXEMboy6bj6+v6CEDDdoKFjJ/ZF0sJx9LN2YW1Rve/vSaZqzd2mCEruZ8
	 5r5WLcKz6cTPQsgmIv0Spw9YYKVXPjOcCL91N75l/MDRsvQ35z0UxPCyWS8vhnHNU1vTR
	 3oed0hemzHadk9z6XkP47dg9gvsLMvjWGfLhM2VhyzJdU5e7R/hlChr9ynWQmPv0XEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914856;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UpR04k01eRhxCBuvCp2udbwQjTl7Va5ZLKc3HZYhri4=;
	b=aoGOmu1mxHi3gasSt3jXZYeqJi7uIIVjDCGsiaUwLhZOJ4WgVn6TI9CBdQP9jLHn3tFf
	 xzozNFYXZaap6TTy+GTYxJpv/QMVCl6y+YWJhyv1qgg2wwrn1yEny6qTSRQJ2MQT+upgj
	 KYCYG4lhUuZzyHxzhPgR99Bmq9ti9237PfOZNlU4/vijQvcLMETDuhnmEAJ/1FLq7EK9q
	 Kr4ee08lw3aN9UlgRFftKw4RrFNE92F2KjkHszxQEY0X1cO8ZJUE2ZXTwQuyJmKfYE3wq
	 vbh7n2INDfcPRQayCd+63bSijZiU1zbZsGrraNLQE6/pHYqzDtHIXh/XL6VLX3Et4mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QjE1RWtj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 398C460A383F;
	Thu, 10 Dec 2026 15:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QjE1RWtj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92DFC1F00A13;
	Thu, 10 Dec 2026 15:00:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914856;
	bh=UpR04k01eRhxCBuvCp2udbwQjTl7Va5ZLKc3HZYhri4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QjE1RWtj5rigcLn5w3txJNFd4kWOk+Wf0hUsmakgTUI9GVncfQ7qu/dK75Jj3mCDq
	 sNOrKUNybK5bns0kcMFW6jT9S155EowVxBdgGExx49A5OT5+nGYWS/fnZpz18iPbRX
	 xj8ypzEVLMRLn5mOAAz6hOQnp3NP8+sDzQJbwGDA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Roger=20Alas=C3=A0?= <vonbloom@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Tito Duarte <duartito@gmail.com>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 416/592] btrfs: fix the fsverity callback where unexpected range is verified
Date: Thu, 10 Dec 2026 14:38:07 +0100
Message-ID: <20261210134042.827980244@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Qu Wenruo <wqu@suse.com>

[ Upstream commit 254e15591ee4590064e0c55285cdcb4f4519133c ]

[BUG]
There is a bug report that on v7.2 kernel, compressed extents with
fsverity enabled can lead to warnings like the following:

 fs-verity (dm-3, inode 257): FILE CORRUPTED! pos=7471104, level=-1, want_hash=sha256:bedf0e7bc93b48694db719001a8d3e79229cc58ee638b41d4149193505090774, real_hash=sha256:ad7facb2586fc6e966c004d7d1d16b024f5805ff7cb47c7a85dabd8b48892ca7

The read itself eventually succeeds, and no read error is returned to
user space.

[CAUSE]
Since v7.2 btrfs has enabled large data folio support, now a folio can
contain multiple blocks even if the page size matches the fs block size.
And even before that, btrfs already has block size < page size support,
thus all involved code should assume a folio can contain multiple
blocks.

However the function btrfs_verify_folio() calls fsverity_verify_folio(),
which verifies the whole folio, even if the read range only covers part
of the folio.

This forces fsverity to verify garbage data that is not yet read from
disk, and causes verification failure.

This is a long-standing bug, but previously it only affected bs < ps
cases which is not that common.
Now with the large folio support, it's much easier to trigger with bs ==
ps cases.

[FIX]
Instead of calling fsverity_verify_folio(), call
fsverity_verify_blocks() to verify only the read range.

Reported-by: Roger Alasà <vonbloom@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/CAELqY9==Ter2XQPRp=gjW5T75T+7kcZCXpn5roF2L6tY6mQNxw@mail.gmail.com/
Fixes: 146054090b08 ("btrfs: initial fsverity support")
Tested-by: Roger Alasà <vonbloom@gmail.com>
Reviewed-by: Eric Biggers <ebiggers@kernel.org>
Tested-by: Tito Duarte <duartito@gmail.com>
Signed-off-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
[ sashal: Omitted the fsverity_info argument from fsverity_verify_blocks() because the verifier retrieves it from the folio’s inode. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/extent_io.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index dbb81c58a2e3c..0ff1f156c4397 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -447,7 +447,7 @@ static bool btrfs_verify_folio(struct folio *folio, u64 start, u32 len)
 	    btrfs_folio_test_uptodate(fs_info, folio, start, len) ||
 	    start >= i_size_read(folio->mapping->host))
 		return true;
-	return fsverity_verify_folio(folio);
+	return fsverity_verify_blocks(folio, len, offset_in_folio(folio, start));
 }
 
 static void end_folio_read(struct folio *folio, bool uptodate, u64 start, u32 len)
-- 
2.53.0



