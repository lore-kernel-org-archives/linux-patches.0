Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438795;
	b=S6LjMTUojoJpw/nHxeyKqVJ6SismKq3WYC91k87OtmlwPmmlp6FCQ9bKu0DscX9av+tE
	 E9oP3YRrRIATZzP9adJ9X0hyvEC18lCKBuQ8E0xonwqBankGvvqsPkQlpYZ9kCwaBnSZ2
	 IdRilRK4XqmpI7s8izQUEr9h5dReMt9Up9ZqyByiOzEBbmQ+JGZn+vQNTjrEpKqLlXC1d
	 V+Urxj+ABk0hplGLX0e/3bP91Queci5/NgBFYjpSXEvtMM4yL5RFJ1dpa+4xGKIRYiJli
	 vE8+H24N2OGg3Ur55XaAW3K5HUE4LiShlJRNWi3ZiKJB6L+81A4CABHMKgV9uOdOgLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438795;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t24bBa987OwPjKlA84y45rhtKM18WRy3GsY3qtWsPMs=;
	b=xmlrNvkrnshiVH0wegq+kqPct9vm0J2g/uiMEbXZ6NbUrJrJSbcTT80bP+B2mNloHwV8
	 wPMPrs3gXHkhtrmPx4paBX2fPmPB/ajWI1k2SW0DtNvi/puOTtx8Iw4HXYSUI6eNUjSIw
	 Yboq41stb8Tle0yjBGolyyTmqA/N8Hvz70UssXLvSpig+197EnIwnLNyqJcNpJS5Hq4Ej
	 ZZolgCv45YQwAqL3WJ9wKQrq0Bgx3OhVCs/QBa5E5+iboMOfSmIDMjo58zjysVPVKpJ5W
	 PQP+hF42q6nAr2OSICn8yr6hRByEuyqtB5Lc6fY3OUh8doP5jQvXkuMj72o1p/LWEUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zGyQ4jm6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F23606A31D;
	Wed, 16 Dec 2026 16:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zGyQ4jm6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 250D01F00936;
	Wed, 16 Dec 2026 16:33:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438795;
	bh=t24bBa987OwPjKlA84y45rhtKM18WRy3GsY3qtWsPMs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zGyQ4jm6QSY+vtvIL4C2dxxhidZ6KCSpfSK79rlQXVWj57iC4V4syny5hQ6telmou
	 ZOZBgxwz4Hj2xpZYfq5ApsmdzRpZzjXVI/XblW7mgkY4yuSuRwOhlh9k+iKbrrBczz
	 7KSmTvJgTUQB8ZQmyHuEwNtwmsroH6OouWNEsFe4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yaohan Li <shunsheng1218@gmail.com>,
	Bean Huo <beanhuo@micron.com>,
	Bart Van Assche <bvanassche@acm.org>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.18 469/986] scsi: ufs: core: Disable exception work before removing hwmon
Date: Wed, 16 Dec 2026 15:45:28 +0100
Message-ID: <20261216145340.307242602@linuxfoundation.org>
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
@@ -10522,6 +10522,7 @@ void ufshcd_remove(struct ufs_hba *hba)
 {
 	if (hba->ufs_device_wlun)
 		ufshcd_rpm_get_sync(hba);
+	disable_work_sync(&hba->eeh_work);
 	ufs_hwmon_remove(hba);
 	ufs_bsg_remove(hba);
 	ufs_sysfs_remove_nodes(hba->dev);


