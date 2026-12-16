Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438497;
	b=zoHDhmzi15gLyuJCPi5Dz9iKtR+8sBHwPZETvVFxqChFOz6BXTTDSkRvvfJyYZThjdVd
	 6kJrMozf8V9lE87nsXmZ57HSJ6+e5BHLGTcszvVF4ZomwtybLxNr3aemCVCo8NNIh7p3V
	 u8zI/EJwhrTuUNP+FkqWjmP6hRafx9S+omsnsKrNMV5NIEL68+P9uutoNu5LjVsforJmz
	 8w2+JoFeYXYac3cvKoZ3JZw3R2ohWAd17HsoN+7aoVWOTLRHa7cLPVIr8ntgNT1n0gMzn
	 lWbzFOvq+oqi4iuXWZjmJXOxtvZ/CGMEjTsrVsts0Y9kCohc7zgLSFke3eLRjk62wxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438497;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/c6kSus8RHJvnEAK/h/+bvXoyRHpAFgMM+LhFCd/HU8=;
	b=vf7p+ve5SmTNcjabJc5deQdZuL1pYq7PUsswnnqdRi+KyoCJboY5HYeKSNGbEuYo8t5f
	 QZm4utRPWTexokDy5rQLGXrE0wp35hr0f9zGISTwzc1TVxcGzsJaTHd1TMVHNpHiWbLhn
	 Ly0jmhOQYqm9qUXih/Tuh3hjL1/lg+NnL67QmoZNER35LnxvtpLzyTxHv7LWymkMqwscl
	 BKVyx8meixOEWdCIzZ8gtfA5WsSxVlKTDPhFukB0dEERFdYxweg0NprA5dS/uXkY36cxQ
	 oP/EIGiT3GO8/sBiXSESfMq3Ae0vsU780HlaTQcRdb6HpezWe9ANWjyr8nQtWb6D1rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sJ2GrD5R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 437A1606A31D;
	Wed, 16 Dec 2026 16:28:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sJ2GrD5R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96B051F00936;
	Wed, 16 Dec 2026 16:28:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438497;
	bh=/c6kSus8RHJvnEAK/h/+bvXoyRHpAFgMM+LhFCd/HU8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sJ2GrD5RcyPVRQIgB/z1PB3x/GiX1us8wqFHyEtpSkK60R+/0uJU0soZ/+Et+I5t+
	 F5LV3ZWqLM6VtqqA61HaCBfZuN51ISCw7Uo6wubXpTDUbNPUNJPbidbqu2ECcQVRPm
	 4X5aDn3lvcz+ntlcY0G/tu+ExrJL1gHHYGzqEDV8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yichong Chen <chenyichong@uniontech.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.18 365/986] ext4: cap migration extent length at EXT_INIT_MAX_LEN
Date: Wed, 16 Dec 2026 15:43:44 +0100
Message-ID: <20261216145337.988601674@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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


