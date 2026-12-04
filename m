Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387837;
	b=yrDs9Is8a2qLJ3pNsrR0xCGpuiVlPYQSoFCI6bllVMgMxfpCdxfwbrqBaWee0a1M9C2M
	 ZI5PqLzCIDzGjfUdcgh+/0SmSiPIiKXNoMrfveFx1Dwwv5VY9UlETC8FIn1o4GPP3TG2U
	 3b69f3F+AqNNS40/DUXZBmq8PWhtWPyAkRQJ6Kcrd/N33RV49YQRiFoTh5kc7GBjHVSCX
	 xDjZgM4v/0kKdAnIX7eR2hxNIYpF3OT9mQ6EyuJf/IqjjQpR/bR9+v6O2cLDqD+63/tEd
	 UoF34hUffDFJcrkVC+mooFfj70GHdfY3zQVxa1oPHT0JycGuT78jFDr+O6HoOvliNyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387837;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pwzqfv+1vZL29rtfC8mz3dBMPpQUbOKwtnMK0ZmKwts=;
	b=oxgAwqFmhNy+iy4p/iZMqMeJicGcFow1pf6Vj6Fj9QnjnvdoIVxf4Ne8phDFI67sfCER
	 DZc2qhF1qbSMILq+1Q6TCYeg0PkdkD485yMYWbGwsqlD740RMvqWI7x6EXGZW5l9YpTTL
	 EarTrYinCOWVJIxZcIbr9NbHRlLRycycbKkOMfo31IHQDZxZtcwpRlcTB+t42wS7Cx5qH
	 w/Rx2FLaUdSbjSwPHfOasEHZ9yBBz3aWJURy1K3ix10HqTc7QIkLel/6CA3KkqVNKJNwt
	 P/mF4gXgZ6p8NAcQQmfBF5ekBkYCf0Vvu86BwAmkJKU6mvRWPw/GD74DHl4lMHlY2aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UA+v+plQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEE4606A32C;
	Fri,  4 Dec 2026 12:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UA+v+plQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BD6E1F000C2;
	Fri,  4 Dec 2026 12:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387837;
	bh=pwzqfv+1vZL29rtfC8mz3dBMPpQUbOKwtnMK0ZmKwts=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UA+v+plQydgDWhsHvlS9A58e1lBaV6A8atpyc3D6PoFTPbfxv3wBhHSNCrmvSwiXb
	 J9CTsRXimdlLidwpM18HHspU5++DzKYkeVnNcpIwlssksTaKDQzw4HtlRWZ4rfHo9W
	 TeJE95gu4gpGYwhdzf+GEOLxdLczObkut2ynKAo0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Daniel Vacek <neelx@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0379/1059] btrfs: fix off-by-one end offset check in report_setget_bounds()
Date: Fri,  4 Dec 2026 18:58:30 +0900
Message-ID: <20261204100654.109024138@linuxfoundation.org>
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

From: Filipe Manana <fdmanana@suse.com>

[ Upstream commit 08f750d9f8930e4ca053913b5ca3fd49fd9268c9 ]

The addressable range with an extent buffer goes from byte 0 to byte
eb->len - 1, so if a byte address matches eb->len, it's already beyond
the addressable range and we should log that it's bad start address
and not end address.

Fixes: 234fdd2815ce ("btrfs: remove redundant check in up check_setget_bounds")
Reviewed-by: Qu Wenruo <wqu@suse.com>
Reviewed-by: Daniel Vacek <neelx@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>

[ sashal: Applied the fix in struct-funcs.c because accessors.c doesn't exist here, and the surrounding context differs slightly. ]

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/struct-funcs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/btrfs/struct-funcs.c b/fs/btrfs/struct-funcs.c
index 12455b2b41de8..7d968f857cdb0 100644
--- a/fs/btrfs/struct-funcs.c
+++ b/fs/btrfs/struct-funcs.c
@@ -15,7 +15,7 @@ static bool check_setget_bounds(const struct extent_buffer *eb,
 	if (unlikely(member_offset + size > eb->len)) {
 		btrfs_warn(eb->fs_info,
 		"bad eb member %s: ptr 0x%lx start %llu member offset %lu size %d",
-			(member_offset > eb->len ? "start" : "end"),
+			(member_offset >= eb->len ? "start" : "end"),
 			(unsigned long)ptr, eb->start, member_offset, size);
 		return false;
 	}
-- 
2.53.0



