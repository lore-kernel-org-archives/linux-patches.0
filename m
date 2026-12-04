Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388326;
	b=4YTiJ2+il9BuEV+45sqR5fjgyoZjnVrREDR4yKDnTr6AWHu0dexDltOyb51o9s4/XXDI
	 mBcw1pvhzLvBBFpZYPEFDV7k8pBDeDTn2b+DiGCNQ2YNMfh37X+13jT7bJwOJLT+yYkHD
	 PcTtdx1PnC/dBT8Of+sAi892QxUVLV/zLi16Bppb9a6D9PB9nwzgNWdYGxr08fpvangot
	 BPJNumfUwInpveUJh57HYHuS8P++XUUfokXmHQl0hf6GbfxLeQ26tEeq4H8hodxueyhY0
	 Ohb6xqu4SezTLv6ssCQ0K5c/lZmVVUDxaxDALibcW7LcJ8hTOXfM45rr3xmNjAcpMPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388326;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hoh19nW6GmyH7+3+00jsMQ7hiAJt4BtwWTTJDpEHmR8=;
	b=e4AzqkEoIyumhyOfkThkx1ZJ7utHEFI+veWTmxS1hAm5dmQqZCAjsVJZqc0RCn8MSmnj
	 U+VSaSAaws0F/a0hD9jIaKf58MitgZVj4g/OCzuJaBwO6RUC9dqw50umt8XFZveimrZ6p
	 xNsRYyUL184Of1GuN4doAp6605D13yKxTgCrGIoiM0m09xsPvV42FTZjMHKGVpD4UhCEv
	 74pRQlut2/ghAcXCIyPe8yNkALl5s0TaD6WwJc40SCru47LmPsty1OHgFN/OBvYjDlkkT
	 AMdx0Gs98GG0WzSlFQ74jyfDYVSSD4hObf1x6y7pxGOeK9BfsBv3qRAEnTWmPH+MLRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nY6IQ1HD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A57F3606A322;
	Fri,  4 Dec 2026 12:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nY6IQ1HD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA3D71F0092C;
	Fri,  4 Dec 2026 12:45:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388326;
	bh=hoh19nW6GmyH7+3+00jsMQ7hiAJt4BtwWTTJDpEHmR8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nY6IQ1HDDVhWcy7ax/elihg4pZck+a0vpw60d4u7BDepd/rPvjZG4k9PQAfzF2MJJ
	 HE7KmyugmGpjfHu3EjlCRHIgaLD9pfSmPz7+NtlC60gY1Hy0yFufR7wOasWOFINjMZ
	 3fyfAc5UUssIDarhYIGdUSn5yh4n1MwhZnDFpEXw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mikulas Patocka <mpatocka@redhat.com>
Subject: [PATCH 6.1 0571/1059] dm-cache: fix NULL pointer dereference on open failure
Date: Fri,  4 Dec 2026 19:01:42 +0900
Message-ID: <20261204100658.944630788@linuxfoundation.org>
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

From: Mikulas Patocka <mpatocka@redhat.com>

commit d12afc2f9ed6e14019fed9c02a74ad699915dc85 upstream.

When __begin_transaction_flags in metadata_open fails,
dm_cache_metadata_close is called. dm_cache_metadata_close attempts to
execute list_del(&cmd->list);, but the "cmd" object is not on any list
yet, thus it crashes with NULL pointer dereference.

Fix this by initializing cmd->list after cmd is allocated.

Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
Assisted-by: Claude:claude-opus-5
Cc: stable@vger.kernel.org
Fixes: 9b1cc9f251af ("dm cache: share cache-metadata object across inactive and active DM tables")
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/md/dm-cache-metadata.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/md/dm-cache-metadata.c
+++ b/drivers/md/dm-cache-metadata.c
@@ -765,6 +765,7 @@ static struct dm_cache_metadata *metadat
 		return ERR_PTR(-ENOMEM);
 	}
 
+	INIT_LIST_HEAD(&cmd->list);
 	cmd->version = metadata_version;
 	refcount_set(&cmd->ref_count, 1);
 	init_rwsem(&cmd->root_lock);


