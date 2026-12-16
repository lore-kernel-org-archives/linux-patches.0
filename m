Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444994;
	b=netxhq8f1P5+ycirJRtoaY1rEj5vm4WaeFGuOhTUYOpTX5cGhBcyVWicsi9uqnpKhQh2
	 Wid/mM1mgIj4H5UiytX/QWBfVfrmaeepO0FP+8QcaYjahy2yI5pcCdz8W0lN5rUYNADML
	 AkHbkI/12rw2hk4gecb1gDyaxjahj8v/od+JVmoNOs/5CUaryNallaWd2tqRloEUNQKvQ
	 BkIwQV4XhHtA7ddpUepN8lnMGi4dvKUaRX5sBZ2w0JIjCamIjUUcXQjlab5a9n74mgM9i
	 B135uXXnCAxOgOl67NQ5UhmXk5I3cNEhhS3AEX9W3xXW68pAYK9WMWaiJKj4sC6rIMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444994;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sSOCziP6xI9YCT6FiK4WcbRbwNwuH7UW7v632nOEqhY=;
	b=Fu6kGiYHMDvxNHQZ4y86qXu7wWDB+rTND/CWxjQPHCv23ECEnraqckvI9MT9+qKTYm/o
	 tibWmaw3pMWX7QprlJTlBZi6tV4XsBx3E5vaoFF49zmuiGGaUnDlE+YT4fFEUOvFjdCtt
	 2aBC9YDAvdQzKwkPzZS1bUoz+Wio/zb5AbP2ZcxoOnS4uX6x2I16lkULBwG9rEF3OTn6n
	 4JqQNL0oBc4ewLVPB4rueE6h4PPllELI4j8Lhz7ASgcAwtZWGQcGsSiHlnWS+Kk2IKOBI
	 fXDnybdYVbliOBrV/Cl0ns3gIjPOXs1mUJhXxG38azbRGKUzRt9ru/uHqeBOnoNhOdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="tKp+Ov/o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07044606A336;
	Wed, 16 Dec 2026 18:16:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tKp+Ov/o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C9821F00936;
	Wed, 16 Dec 2026 18:16:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444993;
	bh=sSOCziP6xI9YCT6FiK4WcbRbwNwuH7UW7v632nOEqhY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tKp+Ov/o06BKXW/atPbwp2+YVHvIQQMMGKm6bZCs9o+xgPYjzeF31uy/EL2J9lzM4
	 0N2uWHOje5soUcK7WMGtosXWs1LJ8GkIm2VMtD9opQOYWn/0LAQgSZjqeV/HcowbP2
	 PavmxEzhf0bHVqdrDxKmvIWzH5l4KEK+FJwKfv04=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yichong Chen <chenyichong@uniontech.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.1 253/540] ext4: cap migration extent length at EXT_INIT_MAX_LEN
Date: Wed, 16 Dec 2026 15:48:30 +0100
Message-ID: <20261216145253.217339806@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Yichong Chen <chenyichong@uniontech.com>

commit b0a3f2c102e8c718e03be45f831e279ba9f6b112 upstream.

update_extent_range() keeps merging physically and logically contiguous
blocks without limiting the accumulated range.  The maximum length of an
initialized extent is EXT_INIT_MAX_LEN, because the MSB of the 16-bit
ee_len field is used to mark unwritten extents.

finish_range() can therefore store a range longer than EXT_INIT_MAX_LEN
in ee_len.  A range of 32769 blocks is stored as 0x8001, which
ext4_ext_is_unwritten() treats as an unwritten extent and
ext4_ext_get_actual_len() reports as 1 block, so the migrated file
silently loses its data.

Stop merging once the accumulated range reaches EXT_INIT_MAX_LEN, so
migration creates several valid extents instead.

Fixes: c14c6fd5c56a ("ext4: Add EXT4_IOC_MIGRATE ioctl")
Signed-off-by: Yichong Chen <chenyichong@uniontech.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20260910034000.3155420-1-chenyichong@uniontech.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/migrate.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/fs/ext4/migrate.c
+++ b/fs/ext4/migrate.c
@@ -70,7 +70,8 @@ static int update_extent_range(handle_t
 	 */
 	if (lb->first_pblock &&
 		(lb->last_pblock+1 == pblock) &&
-		(lb->last_block+1 == lb->curr_block)) {
+		(lb->last_block+1 == lb->curr_block) &&
+		(lb->last_block - lb->first_block + 1 < EXT_INIT_MAX_LEN)) {
 		lb->last_pblock = pblock;
 		lb->last_block = lb->curr_block;
 		lb->curr_block++;


