Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379942;
	b=CeGWsnzEFJjij+oMXZ2Ht1Zqn8Tbz371YQh7L7qdMVnOTSiILp7j1ihJ7ToAmCcgIrcK
	 x6XrCrhk6MF/paV3H+3X7q2MJNEzDUFk4Ujo4Z0CxDO6mBR0CjFOsuenLCTUAM1NPwSkS
	 7q8PTmPXVuc3O8OdCcPQHGIPIyW/r6Njb5KiDG4QvO+HxNHi5V4MgRaM5jj+pfQkWAeFo
	 56yzKISyTkSVY+PcdBJvedkUtatBLkmN5cQxqeUuKSucDVh19NMLgelup3kkdbWnAgv7h
	 SYLNDJbLieki6NTr7/c5cWi2EtA1x7AP9/ZSTiGJs37VchLh4nCTqMByWd19Rf+zGgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379942;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MY5SKmfUOlCR8PbtO2CHA292HMMdJuDKkHsTNQg74NU=;
	b=vyVD8vTtRfYYZr9WhFh5PRumevmd+dBUanqRomHGUyeOpWgbRQaJrZ4gRAD33Qioy9Xy
	 eAt3XvbCoqb2tWxCj5bG4hRwk0k/DfS+m7HGShV2r0q2ONMVN8VeCH5OtPbtP/w1nnS5L
	 72C97rghTlMjmkLWNXH3n0JqCnwadhZbIxkq+MKBXHYhYrtpDFmd3AA3CLtV/ZoF8waXY
	 O+aMCHd7/eJ2tawzMMMZrjc43ipbHh6HRSBpoHoVOZcJqTl3D2sGEoXWvFq/UHUsf1Vsw
	 suU53MmIof4kjffG0tHPV2fQ3Dt21HB8OysojRztMZql/OYG1n2IEnlx9umiJuCVigA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LOuiC8IC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 832E5606A322;
	Fri,  4 Dec 2026 10:25:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LOuiC8IC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0797B1F000CE;
	Fri,  4 Dec 2026 10:25:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379942;
	bh=MY5SKmfUOlCR8PbtO2CHA292HMMdJuDKkHsTNQg74NU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LOuiC8IC4TErWy01HpQiT9Sd+dwcuxDW5ZuKC4fz1uR+zgkgzUSWHaDzP6QplzxGR
	 P8S1EKgYqEAt963R/7qZFbek1sbZSw7G/pRgdiTgh/f4AJyhnt+osCu2EfK98zUgU+
	 0pmo23ug5WE4h5wKP2EtYhsG5h+QjeA7WSFBbtfg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Paulo Alcantara <pc@manguebit.org>,
	David Howells <dhowells@redhat.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 036/742] smb: client: remove commented-out cancel_*_requests() calls
Date: Fri,  4 Dec 2026 18:58:20 +0900
Message-ID: <20261204100636.032056500@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Paulo Alcantara <pc@manguebit.org>

[ Upstream commit a40b17cc9ecaaa85c3615963ec21cfed1c734340 ]

Drop these leftover commented-out calls.

Signed-off-by: Paulo Alcantara <pc@manguebit.org>
Reviewed-by: David Howells <dhowells@redhat.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: Shyam Prasad N <sprasad@microsoft.com>
Cc: Tom Talpey <tom@talpey.com>
Cc: Bharath SM <bharathsm@microsoft.com>
Stable-dep-of: 9bd8ee0c1614 ("smb: client: don't replay handle reopens inside SMB2_open()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/cifsfs.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/fs/smb/client/cifsfs.c b/fs/smb/client/cifsfs.c
index 5a22796f2e957..5518a62549806 100644
--- a/fs/smb/client/cifsfs.c
+++ b/fs/smb/client/cifsfs.c
@@ -869,8 +869,6 @@ static void cifs_umount_begin(struct super_block *sb)
 	spin_unlock(&tcon->tc_lock);
 	spin_unlock(&cifs_tcp_ses_lock);
 
-	/* cancel_brl_requests(tcon); */ /* BB mark all brl mids as exiting */
-	/* cancel_notify_requests(tcon); */
 	if (tcon->ses && tcon->ses->server) {
 		cifs_dbg(FYI, "wake up tasks now - umount begin not complete\n");
 		wake_up_all(&tcon->ses->server->request_q);
-- 
2.53.0



