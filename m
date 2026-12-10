Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911168;
	b=M3jsijzTm6lsVLwnEdj2I6P2IlNEX2v7rbeLkZfoj4ef46hqOGe5nkb4ra1ApSOibZlr
	 7ZexWXpBNpUXO4BV/+BWp0AanDU2fmh+74OMv/oXKw66rIJaXs4Whn0l6e2anpCWO3FM3
	 /rrim1SJIGqynuJmK7ZWCvwvvz2vlu3SvE/MYmoc+lrnO99tlvBAedAxmPlLn1VJ39eq8
	 EqenPQfbtCHSx1wsvXWuXZrpq0K7sqIt8pGE8/3E/fAOxc+jIVhnDCW84JWNsr5Jf9IDr
	 bQpZroBqqklXhYtQc6X9PfpXOXP+j037ghKwvKi69uoI3aGz0G6nrnFXz2Mn4/toX+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911168;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5QSzSNnEaShU+nCTBvX8SX3FgObWp73kKPkN9svMnlQ=;
	b=Cohv/WX6Xu9oBOqq3/lk+danqLHJO3txQhpUQGBRvszjH+lljMmT4Iub2cLcaQpw9i8T
	 HSmpfrcJWYuJCyujE+SoY7Au7DOqzstTCmghCtmcNYSUqef6mHCwdHNc8OaR9a32xqMpY
	 9/VCAC5d1r8tm23M33/lrFEQsjWZDyhPdqZT4aXWRatkWLcplFvD/72tLoZNP5sTBSYuW
	 8OLjJseLgiICdi2kzrgXU+o3javUP4lDEm+Qg/w08axRhrKzoc1+2mXCTD9GYWBZ1XOWd
	 Qi0Y2gltbIXh9MyVtINRJCn0zoG7yXKS9rGMWnVLyZzgjpVnvwZP3i38ghD/dW+R4LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i3P1i7Qf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C24F2606A31A;
	Thu, 10 Dec 2026 13:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i3P1i7Qf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 213911F0092B;
	Thu, 10 Dec 2026 13:59:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911168;
	bh=5QSzSNnEaShU+nCTBvX8SX3FgObWp73kKPkN9svMnlQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i3P1i7QfXCHIS+5NntKbnj21EENY4wSjpzu0bdeyPz59qUAeGDaYqbaOKbhSoaYfi
	 k9nO6n9y8zgeMY9HClvcnRpgnPDX6SZk1nP+huMvx/h8We9CynL42kZN8lc0/+Ftmf
	 /TjrQi+7Wu6rQDt1ZX9TOTMm+WcubNHfqKra+TYQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lin Tzu Yang <rongh7426@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 323/509] nvmet: use scnprintf() in the passthru device_path show
Date: Thu, 10 Dec 2026 14:37:50 +0100
Message-ID: <20261210134031.910351576@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Lin Tzu Yang <rongh7426@gmail.com>

[ Upstream commit 24ceb59772a29ae70b5f0f23c4835f00310d1b41 ]

nvmet_passthru_device_path_show() returns the value of snprintf(),
which is the length the output would have had. device_path keeps up
to 4095 bytes, and for such a path the string plus newline does not
fit: snprintf() stores 4095 characters and the NUL, and returns 4096.
configfs then hands all 4096 bytes to userspace, so the read ends
with a NUL byte instead of the last character of the path.

Use scnprintf(), which returns the number of characters actually
stored. A path that does not fit now loses only its trailing newline.

Fixes: cae5b01a2afc ("nvmet: introduce the passthru configfs interface")
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/configfs.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index de36d72cfb98c..077055558ffda 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -916,9 +916,9 @@ static ssize_t nvmet_passthru_device_path_show(struct config_item *item,
 	ssize_t ret;
 
 	mutex_lock(&subsys->lock);
-	ret = snprintf(page, PAGE_SIZE, "%s\n",
-		       subsys->passthru && subsys->passthru->ctrl_path ?
-		       subsys->passthru->ctrl_path : "");
+	ret = scnprintf(page, PAGE_SIZE, "%s\n",
+			subsys->passthru && subsys->passthru->ctrl_path ?
+			subsys->passthru->ctrl_path : "");
 	mutex_unlock(&subsys->lock);
 	return ret;
 }
-- 
2.53.0



