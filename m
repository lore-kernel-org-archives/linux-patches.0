Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910722;
	b=d1OrDJmr+2Ql7qrJj2C/Wl1hySsfZYSNl5nGFZfOhW5lZdOlRe7mvyNn9nDSEAfNA24y
	 1R+75W+5P6212fWU0hSG+9fBt+YAX86edh4uQPXUy8j168OXvGBbf1Z+1cwa9RUalOUIv
	 l5al8wDJXFH81U/joJfFJBhw4cU3TpPCoqUs6FTlUakp/7Tb58Z4O+CmXaviu/zOYv4Cu
	 21V3oZ25JrbfjiHEkisc53bSuzlUICBzVabn5Vkh7Xm+DpObmX7IZ+ccJ+4Y+i9xJ4hCK
	 Ulf3ELH5plhfbcnRlRtqvIAreaRBsyePQ347h0xRtF66pxLqzuo1PzYZzs+h8y90UbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910722;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pU9GKLg3RO9JIGtVe9B/kupXnvW7u5RAR34irMOmmnQ=;
	b=dqMxOrtrAMbuFtRMzTZ4sZlzT/NQRjq5khjCBE0iStRCEVoiLrhN5hlsi+XBQHdXcJry
	 FjaivvZ6rxHbrxh0IjUj5kZjs56BSBezO+s3lPCdfg5FtoAtjV3ohVKtHoyNQawj4PiW6
	 siMo0gfHmydlqIG9eMGFUdGFUWOru7jLZ0bxV59woO10ERCpLdQS+nvxTvesci0cZUUHp
	 XHbiwWjhYfVAn121/oIngmUHjcdxOSdtS1p51VuR5zAGM0xBMk8Fi9zPIfRA1gfERTAbC
	 mf23s/WiANCMia5/oQ+hSYI2OPvjMVCL6aWvMZW5wWm4DXs0f3e9fUkvQ0dCMAY7ORA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=upmZIKhA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE247606A31D;
	Thu, 10 Dec 2026 13:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=upmZIKhA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58BBE1F0092B;
	Thu, 10 Dec 2026 13:52:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910722;
	bh=pU9GKLg3RO9JIGtVe9B/kupXnvW7u5RAR34irMOmmnQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=upmZIKhAflMQn44+OOMXgGNMoZZlYBgnqeQgqp6z7iqLEyhpCBbxJiFn+qQXH1hmp
	 DGkceNWIwX802uvBZb2aXEWKd48YJdmVvnShtjx4ZOnRuHvbYbWTgzaWbK5x7kNnqj
	 YlGyLfsY+xL+d9a4GsoHa7u3rEqRgHMdrfITOsYM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Filipe Manana <fdmanana@suse.com>,
	Naohiro Aota <naohiro.aota@wdc.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 215/509] btrfs: zoned: dont fail start_transaction() after a forced commit
Date: Thu, 10 Dec 2026 14:36:02 +0100
Message-ID: <20261210134029.069107860@linuxfoundation.org>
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

From: Johannes Thumshirn <johannes.thumshirn@wdc.com>

[ Upstream commit 86c76a3fcde51c02da8d9994a96191fc673120d8 ]

On zoned filesystems btrfs_delayed_refs_rsv_refill() returns -EAGAIN if
the delayed refs reserve exceeds half of the usable metadata space.
start_transaction() then commits the current transaction and refills
again. With concurrent writers, or once most of the metadata space-info
is zone_unusable, the second refill can still exceed the cap and the
-EAGAIN is returned from btrfs_start_transaction(). fsync(2) passes it on
to user space.

The cap is only meant to trigger a commit instead of overcommitting
metadata. After the commit has run, continue without refilling the
delayed refs reserve instead of failing the transaction start.

Fixes: 7bcb04de982f ("btrfs: zoned: cap delayed refs metadata reservation to avoid overcommit")
Reviewed-by: Filipe Manana <fdmanana@suse.com>
Reviewed-by: Naohiro Aota <naohiro.aota@wdc.com>
Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/transaction.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/btrfs/transaction.c b/fs/btrfs/transaction.c
index ffbfaaf53f969..bacddea87f211 100644
--- a/fs/btrfs/transaction.c
+++ b/fs/btrfs/transaction.c
@@ -699,6 +699,8 @@ start_transaction(struct btrfs_root *root, unsigned int num_items,
 			if (ret)
 				goto reserve_fail;
 			ret = btrfs_delayed_refs_rsv_refill(fs_info, flush);
+			if (ret == -EAGAIN)
+				ret = 0;
 		}
 
 		if (ret)
-- 
2.53.0



