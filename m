Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434636;
	b=gV/IQ1cNVpC2RUIkvA9BDdAvz/f3XBBNUT3jopP8saq5AlvsoNSrVdclBb3tpyKPRJuC
	 2NYPm19yebYwpD3PiAy/m82MxTcyYkOIjDo0j/rRf7XtH0W8GVu/eln7GThOc4z9wfY0x
	 NY3ATEoIAVSdv8TTikh9FKxsdiRc/jOlhLoLoigvczc5Uiw629kMC+BWyyDIkvwRqhhKS
	 3q4AEdvuH4z9/4VVinvIZ4/F48g+74BIhFsSbrwhp7DJnxsUEZASomgan85XRzz0YjVx1
	 Y4IT3oFPJVDkdSGlBYGIwR5kd/SVKFfOmgrsxlWKYoF5Q2MPVVj7308ObnsOlE0qqkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434636;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7RfIVTt69ez5N4Owu9QQWle7daFZ4e4UgS8FiCJ08GQ=;
	b=3UCN7zeLC7PYYtIdfbzN/I+qZFHsU41EizjZ6GWoRhlp8t0VhxOuXcZaxDxRLNH7Phqy
	 zALGDPCHGNdKzb5DbSbpjH6cElLtZZl93Ql8yFoesM5uDDecRA7rQkI5JckNApBgBT4tb
	 BjDylXzGIQlDFn7lubEjrh0UYx4pwNDSg9NB9BBYhVA77DmbxhjCENVxCXDLdyql7XbPk
	 MhcbkKhWmiWxjqUtQj5oBSWxg/4cD6q4QLwwTqWa/3U6a165ajE7i7o4KaljoefqT/4H/
	 EolO+9jAZ8G+e/5PQ1xd581ePK3Yx8583BGPj0fAfsIy9tUFv8pg8yOxyNCg7NR/LcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hdemZToI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C72B8606A336;
	Wed, 16 Dec 2026 15:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hdemZToI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ECE71F01568;
	Wed, 16 Dec 2026 15:23:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434636;
	bh=7RfIVTt69ez5N4Owu9QQWle7daFZ4e4UgS8FiCJ08GQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hdemZToImAk+MHGVTMEmE9CmcQ1HPiW43XXVWUCVvLgUZ/tREP4MqTGXSmfCzdlPD
	 ra/uxkipCYK1tPFJZdLEq1vqQBo+/JL6o8gQuXgIyE2OO2ciqPbfTjqcqvlFYdM3t7
	 +InvijjmrryYaCmSfzyg089Xrk2ppJVSakd7UF0w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yichong Chen <chenyichong@uniontech.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 7.3 0408/1124] ext4: cap migration extent length at EXT_INIT_MAX_LEN
Date: Wed, 16 Dec 2026 15:42:29 +0100
Message-ID: <20261216145352.607894539@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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


