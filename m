Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388347;
	b=jVwPda06Mb2cn2YgYBGVJNDqwAdq9VTZ3OJPo8PEsu+CknDJp70ipqVGhTnb3sbnxyT9
	 HRSSEQxJYM7y3ezbDcMB3Gm1cvb52RZMz7IRBpTPx2/TMjXFQYXNaxYrfPW5b+yIbybPv
	 dVQmbqpvLc6O0d5nhMkDcJLcwP+Wrp+3TZ9G/FFwEtrsqgHjbqAdbdzge2bn16YANKioa
	 mP2Gw9UPWwVhK/k8+lGsWU6HOd+UbodZNTIoq/FfXRE7wQ1twrArezIpjwJPL6SPS42hR
	 d/ZPn0MnmZc1vpgaGNgopiF0UvZyHb6grHPm7B5L1xDleqr76o39X87oHU4n3BB47Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388347;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sMiu01UspYtO1ksRx38ZKMtpXDChj9dapTUZoPCG//8=;
	b=yxv7huq9UALx+SVOgBHIgvSm5CGMtFSqafvLsdS1RzKz+NElerFe1SnpTQa4RHFN/TRf
	 MFLtO6fvBiKGKab6TeM6CA/PtEbRXIE/PLD9aP/zVjJMSSwZN+sDzmNDK/M6VdfOKjskH
	 QqbmHwUeRqIUeZqb1z/q0Q6QtolnqPHSv2a2mhttq13JoXUcl0rzB/1fXRwaZt5M3f/n7
	 uE56BjfyDVfMwydVjZgauFytLW7Br1WsoQZ47lspDra5rbfb/kw69AjsF7On/Nf2cZOW3
	 iwUd3PP4Bsl19gdkoXzEuzzrvGJ2gIZhALALIjX9Rnj5N4viiO10Fvcso9W8G4zuqIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sTpZMR6p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD0CB606A685;
	Fri,  4 Dec 2026 12:45:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sTpZMR6p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 469E81F00A10;
	Fri,  4 Dec 2026 12:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388347;
	bh=sMiu01UspYtO1ksRx38ZKMtpXDChj9dapTUZoPCG//8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sTpZMR6plvA7r1MZphiFGtUmR+VPWS68XmF8eV27WNPSKwEbCtTqQU/LS0QI+PaYq
	 SfJyjno9/aZqcSMpNC45teluOfpzidCmDIAqeS01gAd4V+ytCX78kwq2HsQi9/vOOi
	 GGU3f3SGUPUdXnVbRHmeQdOJTbkOXkiZ31GHq2zc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mikulas Patocka <mpatocka@redhat.com>
Subject: [PATCH 6.1 0577/1059] dm-thin: fix leak if __set_snapshot_details fails
Date: Fri,  4 Dec 2026 19:01:48 +0900
Message-ID: <20261204100659.110517689@linuxfoundation.org>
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

commit dfb95816cf6f2f2660af2ec64c65dc204c60b5e7 upstream.

If __set_snapshot_details fails, the variable td is leaked - this
prevents any other snapshot with the same id from being created.

Fix this by removing it from the list and freeing it.

Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
Assisted-by: Claude:claude-opus-5
Cc: stable@vger.kernel.org
Fixes: 991d9fa02da0 ("dm: add thin provisioning target")
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/md/dm-thin-metadata.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/drivers/md/dm-thin-metadata.c
+++ b/drivers/md/dm-thin-metadata.c
@@ -1224,10 +1224,13 @@ static int __create_snap(struct dm_pool_
 	__close_device(td);
 
 	if (r)
-		goto bad;
+		goto bad2;
 
 	return 0;
 
+bad2:
+	list_del(&td->list);
+	kfree(td);
 bad:
 	dm_btree_remove(&pmd->tl_info, pmd->root, &key, &pmd->root);
 	dm_btree_remove(&pmd->details_info, pmd->details_root,


