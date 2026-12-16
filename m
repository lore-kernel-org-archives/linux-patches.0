Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441427;
	b=DeO1Uk3PuwOWz5GFF3ShATAhYFHwjmSK+cNBm8L+FzZKMc7ZIlHXPp9mNadivIN0Whm4
	 GZyBtB4dMSgOcNGY6NXBWwPTZbaYlu9Q9YZwgzr3L9lb3KN16++zbOUu4eTS2YCI+Qdqz
	 pYiNF/D85vHetXRep/D+Zpi/0wcr5sMBmSbitwj6PWrIxC/6lECSEr2lsXo6ENPA1PLiC
	 CGfKL7O8szoDFuFpZALXr06Bz25QqqjY8eGebyQ3gnOu3T1zwVJjTMx9XEouoQVj8ot3j
	 KWWMZGEAVXVKHV/wpi8+ozW5uz8h0MhwrR+qRKnJ/1wvruHFrg1qU0QQqAfAxaX2Jkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441427;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qhLL72otzY5qUVyRUITF1z7Q5iT6NrU0TU9sjown0Pw=;
	b=jkLtmK0OFYG5RVkZJSRXzDR/wCLstJZJ+6oVOiuJm1YToX4ozFrbXJpBG2++gkSNJJmB
	 Zk9t0ctHORJpb26w/GVjd/523a6Jaof6fl66IYEsNHtPqfiBxgQkjHmgtTLvUclpYuUoD
	 OLTQrH2XS80GhmM8QCdhEGs8rbeOQYDMfyAcdi1kFSxO2N6U8pfvIFyvPNrF/Td1RJKMz
	 QtsqQ0327RhDgf8kikq9W0O+GdbIFf1yrv6T2g6/hYl/Wkctizl//r7a04+WnRLYDSvti
	 rO5qZFDnli5aw7QDM69/62CoV6K/TxToGBDG/L+MlwR9D7ObgDheyi2vW2dgbN7JR1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tzMbnx1V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CBF2606A31D;
	Wed, 16 Dec 2026 17:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tzMbnx1V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 670101F00936;
	Wed, 16 Dec 2026 17:17:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441427;
	bh=qhLL72otzY5qUVyRUITF1z7Q5iT6NrU0TU9sjown0Pw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tzMbnx1V4rPfXkbP/Fq/fqK39gmElGT2TkC6mNpzsxJaaZ4LO4ugGHUtXa+n6bG4E
	 AvnwGlOQg+b0dsX623OFXRU2nUFGKOD04HgcaANDKhbyHMirPWq+e/v4BzdC1yHPo1
	 +x8GL228X7oK32dPrgYpgm3UqI5D2foC78XQ5j5s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yaohan Li <shunsheng1218@gmail.com>,
	Bean Huo <beanhuo@micron.com>,
	Bart Van Assche <bvanassche@acm.org>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.12 419/747] scsi: ufs: core: Disable exception work before removing hwmon
Date: Wed, 16 Dec 2026 15:48:09 +0100
Message-ID: <20261216145317.348223244@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Yaohan Li <shunsheng1218@gmail.com>

commit f38b29f3e677050bd3ea6f23b270934cad181dd3 upstream.

ufshcd_remove() unregisters the hwmon device while hba->eeh_work can still
be running. A SCSI completion can also queue hba->eeh_work later during
scsi_remove_host(). When the worker runs ufs_hwmon_notify_event(), it can
access the freed hwmon device and trigger a use-after-free.

Disable and drain hba->eeh_work in ufshcd_remove() before removing
hwmon. This ensures any running handler finishes while hwmon is still
present and prevents later SCSI completions during removal from requeuing
the work.

Cc: stable@vger.kernel.org # v6.10+
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
Reviewed-by: Bean Huo <beanhuo@micron.com>
Fixes: 322c4b29ee1f ("scsi: ufs: core: Add temperature notification exception handling")
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Link: https://patch.msgid.link/20261127072503.3922964-1-shunsheng1218@gmail.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/ufs/core/ufshcd.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -10386,6 +10386,7 @@ void ufshcd_remove(struct ufs_hba *hba)
 {
 	if (hba->ufs_device_wlun)
 		ufshcd_rpm_get_sync(hba);
+	disable_work_sync(&hba->eeh_work);
 	ufs_hwmon_remove(hba);
 	ufs_bsg_remove(hba);
 	ufs_sysfs_remove_nodes(hba->dev);


