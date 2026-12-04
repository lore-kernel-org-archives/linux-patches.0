Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388329;
	b=k8kIKz1ej/2rsaBnveth5KWeTVttI+C8yvltbGv2P6suBugqF6c7yTB0JlTDQsEQN7Cn
	 xChClJ7qiuGpX1tc+lH4cTuV4l+ZxmUCf694Nvk9aBZiTx+RlvN3ao3xHX+2IPkKyAtDs
	 Ztfm/BEscg1AD7oQ3Z7JmOkLXjEGKKpLO9vAMbkzuug/KBJ2eDrVZXlATL/8FGKj4ULKJ
	 cmqxDh/H/42hcWk0qf6FDfguG6nssloiEqxSaaASpqAtCydV/9bHPHT+ihKx/wkviN0c+
	 sdRcNyyveHOg4tjx9BRbnhWPkgYdVrOamsOecx2PMV3gYL3VsrRt/mW//xicRiSFkLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388329;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KbBSJgdbdLJR/8smmiD7eJefWx5Reu/0ydxSLSo9AkU=;
	b=FchucWmmU9neiv1Ed/QgNeuEV3NAak7ZgZi1RUZvJFX3Q7150dKNsHreb2l7WdUUzx7S
	 JyDWutkgbxRhq83Nm5y3bwsWsIqAFQKfiWI/CBpPKn183lKOeBAizURuoQuFkhaUTeern
	 nt9RyE0Y892PawY/EKPbqItblzdyx1YiazSfDZuvZaGS/2VrIqMlqSggRX3y9dtweEKat
	 4OAvn5xVMUfG2LZZ6k2jKUS9DYpszFrc9as3GUVc+NmFNVSShlB5H+gjHmquiR3VBHuT4
	 QWOoQ/oOdyVvG+LNfRUjJrRsamOUifvNHP2V7GigPwmsOxgmt3Ua2akrOkuo+EHn/5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pUFY0xTw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E431A606A322;
	Fri,  4 Dec 2026 12:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pUFY0xTw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54EE01F00897;
	Fri,  4 Dec 2026 12:45:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388328;
	bh=KbBSJgdbdLJR/8smmiD7eJefWx5Reu/0ydxSLSo9AkU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pUFY0xTwrFdEocXgA0MOF20aOZ2aOnl7P3t0/laaQZBXN0rgLmbSF6DXPdHceU4Q0
	 7XoZMn75ktFTRaW14GKUlIfbt6yHLcGWxVsZAbQWnCEeneGcSmRqXzZNMbAQxFbuYl
	 tR07Esj61ojPMVIV3CtZeiQJtvbuRjjElztP6Ng0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mikulas Patocka <mpatocka@redhat.com>
Subject: [PATCH 6.1 0572/1059] dm-cache: fix ending a cursor that never began
Date: Fri,  4 Dec 2026 19:01:43 +0900
Message-ID: <20261204100658.987927687@linuxfoundation.org>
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

commit 421420758be348cb90715bfaa26e1211a12ff1d0 upstream.

If dm_bitset_cursor_begin fails, dm_array_cursor_end(&cmd->hint_cursor)
is called. However, cmd->hint_cursor was only initialized if the variable
hints_valid is true. Thus, we must also destroy hint_cursor only if
hints_valid is true.

Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
Assisted-by: Claude:claude-opus-5
Cc: stable@vger.kernel.org
Fixes: 629d0a8a1a10 ("dm cache metadata: add "metadata2" feature")
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/md/dm-cache-metadata.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/md/dm-cache-metadata.c
+++ b/drivers/md/dm-cache-metadata.c
@@ -1450,7 +1450,8 @@ static int __load_mappings(struct dm_cac
 					   from_cblock(cmd->cache_blocks),
 					   &cmd->dirty_cursor);
 		if (r) {
-			dm_array_cursor_end(&cmd->hint_cursor);
+			if (hints_valid)
+				dm_array_cursor_end(&cmd->hint_cursor);
 			dm_array_cursor_end(&cmd->mapping_cursor);
 			return r;
 		}


