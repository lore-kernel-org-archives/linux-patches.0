Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436182;
	b=DN0kSQbpu+ht6saG1fx+jAWTRCuWcQY+kqWVXpgRm+VWYrPDRLF+6B+U1kVEFAuxwDy9
	 DwWLKTfGXtv7Q93J6wh814441jbhuWV4odKPWlGbOX9qJw7njrOLhmImTr8EK91j9D/lx
	 /5dzc+UcV6c7/bepPaeC6pJhJNGTmoUUnSy9WyKcYe1KURCRf+bZ4FW/IOFAWW7KgwaJO
	 YyuqyHza91uKvWT/59NizScSxf83Ecl1BaJ5DMACwkmInCDC1bgZDq2SwgCeXJVd+uizk
	 mbXnTbZSDDEMI6dPwnSDoA3VZQsPja7FmTLPv/qjZqCLJLXjlLdLLHk8Q7RCNg45SAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436182;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OhvGIOSw4BaTVBMycDuAMhmscNKd/VCmx8Zwo4X/Cv4=;
	b=clK3J06XDaxJ43ecrVu78RhAlCRH15wkwiLp/xVN6GreFDOgQmGLDwgqmeqzNZePAdQa
	 7bv+lzT1+Shsz610t6tkBuDF09NbLW+exSmfd69AhYKpNWgD/2mhXTmYDbAIcrspPGjbc
	 E5e0kw59DFrpHTPUkYGxdBCeY0hJOb6wEn4rq/fTvcD6RkzQnhBLz3frAIyhYoOQCKFJv
	 9gtiO/RDdzERVodbtjnTwTJ9T4QYqh08NIXchucRsZs3/ejUYRdtjL0rxsAVU7jLeveNv
	 nLWrlMjPcJvR7/Jj3uy4Y1t02a1Lz4rPut3Rjz8XMy7tGggBZZdkB8nY53qtEALZWOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z0k4s1zS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC9E606A31D;
	Wed, 16 Dec 2026 15:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z0k4s1zS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97EA91F00936;
	Wed, 16 Dec 2026 15:49:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436182;
	bh=OhvGIOSw4BaTVBMycDuAMhmscNKd/VCmx8Zwo4X/Cv4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z0k4s1zSD6cF5ICthaInTls5sVM2dIRY2buxwr3ZJzSYQD0k4a9XsJKiLOaPL0Gqa
	 a0o7MUoK1ITET9eICTMyNcDDLEcHOi26SWgV0x8u6BPunx5IBmK3xYX5WI9aP1Omlc
	 IqljRYIvazx+DgG+adIkAPSMGBR6DqHKXoudv29E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jaeyeong Lee <lee@jaeyeong.cc>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 7.3 0964/1124] wifi: cfg80211: initialize BSS nodes after failed rehash
Date: Wed, 16 Dec 2026 15:51:45 +0100
Message-ID: <20261216145406.959109754@linuxfoundation.org>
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

From: Jaeyeong Lee <lee@jaeyeong.cc>

commit d27d35947de7e2fd5e05f2d6ff69f95f3b333115 upstream.

cfg80211_rehash_bss() removes the BSS from the rbtree before trying to
insert it under its new key. If insertion fails because another BSS has
the same key, the function removes the BSS from bss_list with
list_del().

The list node is then poisoned rather than initialized. As a result,
cfg80211_unlink_bss() does not recognize the BSS as already unpublished
and calls __cfg80211_unlink_bss(), which deletes the poisoned list node
and the already removed rbtree node again. This can corrupt both
containers and crash the kernel.

Clear the rbtree node immediately after erasing it, and use
list_del_init() on the failure path, so later unlink attempts recognize
that the BSS is no longer published.

Fixes: 7f12e26a194d ("wifi: cfg80211: make hash table duplicates more survivable")
Cc: stable@vger.kernel.org
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
Link: https://patch.msgid.link/20261118135524.301519-1-lee@jaeyeong.cc
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/wireless/scan.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/net/wireless/scan.c
+++ b/net/wireless/scan.c
@@ -1784,8 +1784,9 @@ static void cfg80211_rehash_bss(struct c
 	lockdep_assert_held(&rdev->bss_lock);
 
 	rb_erase(&bss->rbn, &rdev->bss_tree);
+	RB_CLEAR_NODE(&bss->rbn);
 	if (!rb_insert_bss(rdev, bss)) {
-		list_del(&bss->list);
+		list_del_init(&bss->list);
 		if (!list_empty(&bss->hidden_list))
 			list_del_init(&bss->hidden_list);
 		if (!list_empty(&bss->pub.nontrans_list))


