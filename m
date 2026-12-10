Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917575;
	b=sJB1jhaMa8EcZanfjt3NiSg41Hc6YG6ZWx7VOTPD39zNsUbw9YpmjqUBMmm6mKQbiMhQ
	 6Im3AbmuvbT4+3nlp0MKrTCj1IGAUnO2zRE5jPnLTjrwH/3NyrJtEZrhol7b78Njysk54
	 GKFi6TBUrnFkVBqUgEEzYpGXCoFYSEtLlZonKtazF9/5n7Dc2f7SxlamKnFHuh1sTQkJX
	 K3EIEdslWNgtNM+udvbXoQiKGObAJsem0UqV/xNxS8nVv/fUN67xgw3NrGefLLwm3QkpK
	 f2DmGIyhKxnZIcWwA6jMobQTIQkxArv/xx5x26O2Ges3JrKTVW4rtiDXWLChAIjongw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917575;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hNaPWY8TAhmf9kFznGb6BacxHcsaOqtTarbeAp71mBE=;
	b=mswCg/Ili/p+J02Nc0XMNTClk6TWXD/Ad+Zpz6Okam+sjQnXGBCu0UnrtLrNW0Bg/l1i
	 PAVS8GmRwuKPQvbjdPxwv9mk+LGDD0vQD025kjJU6N+ReKk4NYmMwuw0yEoFrS1ttNVRE
	 WSU6rfeJOtw2mo0iK98iHylh9+evKwERBtfYN6aZfqBC4K+WHI41KRnnjaCVS+13K2x/c
	 ijLh1voAfyLyWklKZtqfSIsyCnlHXgg1loMftOWH0mFa/6mT9V96x+py/KRsBGoWQKYWp
	 2mh5ZPGbY9HBaEJNcpUSgUbLRvZVw1LQYamBylzEtFRsA8uoF5U3nkXXIcjdlnI1ugw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Oqmr4i5A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44626606A31A;
	Thu, 10 Dec 2026 15:46:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Oqmr4i5A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 993BC1F0092B;
	Thu, 10 Dec 2026 15:46:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917575;
	bh=hNaPWY8TAhmf9kFznGb6BacxHcsaOqtTarbeAp71mBE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Oqmr4i5A8O8OImX4w0xRhKvLawVAvNvwOCnAq2piVqXCe0cxQJTjF15PIuJekTAEp
	 uDxHoPoV1sj5/jWEqeMt6zTNW3OedXIg0XxR8fNPwZcC0Hl2WJBn5XZElybrGs9X2w
	 uITmjdZ6Wy4wrwIcYBA9KLtLdbaQ5qhx1o1zwFBo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fredric Cover <fredric.cover.lkernel@gmail.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 279/443] smb: client: fix out-of-bounds read in dfs_parse_target_referral()
Date: Thu, 10 Dec 2026 14:38:02 +0100
Message-ID: <20261210134027.529419689@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Fredric Cover <fredric.cover.lkernel@gmail.com>

[ Upstream commit 86aacc2f3f6ba18e1d87feee24f37c94b3ce863a ]

dfs_parse_target_referral() decides whether a prefix path remains after
the consumed part of full_path with:

	if (strlen(full_path) - ref->path_consumed)

strlen() returns size_t, so if path_consumed is larger than the length
of full_path, the subtraction wraps around to a huge non-zero value.
The branch is then taken, prepath is set to a pointer past the
terminating NUL of full_path, and *prepath reads out of bounds.

path_consumed can exceed strlen(full_path) when the mount charset is
not utf8.  The referral code derives path_consumed from the canonical
path, which is in the DFS cache charset (utf8), but it is applied here
to full_path, which is in the mount charset.  Each non-ASCII character
in the consumed part of the path that is longer in utf8 than in the
mount charset makes the count too large by the difference.

This was reproduced with iocharset=iso8859-1 against a Samba DFS root
containing a link named "café", mounting with the single Latin-1 byte
0xe9 in the path.  On an unmodified tree such a mount fails earlier
with -ENOENT because the path is converted to utf8 twice in
setup_dfs_ref(); with that fixed ("smb: client: fix double conversion
of DFS path in setup_dfs_ref()"), the mount reaches this code.
full_path was 29 bytes while path_consumed was 30:

  BUG: KASAN: slab-out-of-bounds in dfs_parse_target_referral+0x26a/0x270
  Read of size 1 at addr ffff88810db89d5f by task mount/1743
  ...
  The buggy address is located 0 bytes to the right of
   allocated 31-byte region [ffff88810db89d40, ffff88810db89d5f)

Compare path_consumed against the string length instead of subtracting,
so that no prefix path is used when the consumed count covers the whole
string.  With the bounds check in place the same mount succeeds and no
KASAN report is produced.

This only prevents the out-of-bounds access.  path_consumed is still in
the wrong units, so a non-ASCII link followed by a path component can
still produce a wrong prefix path.  That needs a separate fix.

Signed-off-by: Fredric Cover <fredric.cover.lkernel@gmail.com>
Cc: stable@vger.kernel.org
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
[ sashal: Adapted the fix to cifs_compose_mount_options() in cifs_dfs_ref.c (variable fullpath), since dfs.c and dfs_parse_target_referral() don't exist in this tree. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/cifs_dfs_ref.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/smb/client/cifs_dfs_ref.c b/fs/smb/client/cifs_dfs_ref.c
index d8a20283de0df..cddc655db7ace 100644
--- a/fs/smb/client/cifs_dfs_ref.c
+++ b/fs/smb/client/cifs_dfs_ref.c
@@ -154,7 +154,7 @@ char *cifs_compose_mount_options(const char *sb_mountdata,
 		if (WARN_ON_ONCE(!ref->node_name || ref->path_consumed < 0))
 			return ERR_PTR(-EINVAL);
 
-		if (strlen(fullpath) - ref->path_consumed) {
+		if ((size_t)ref->path_consumed < strlen(fullpath)) {
 			prepath = fullpath + ref->path_consumed;
 			/* skip initial delimiter */
 			if (*prepath == '/' || *prepath == '\\')
-- 
2.53.0



