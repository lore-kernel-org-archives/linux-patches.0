Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443038;
	b=hNqzcpbeur6+RfmGSEf19PiSEpwGZs+Fl3hfYdmV0kVSyqvbrQjTveAM+YBnO20gwK9x
	 4LdfX5jx1MRwD6pzhhRlfod7IlAoVigX6F9xC3meCOj7UOCKC4m4VJOo89oicy+aSwtAw
	 gNAgFDUfhIg2MMA83aKb2VA4feT30xEto4VJwVMAsD7jjmVpjzH5PgXp3jQpwgtk8Qrce
	 A2z9C9knD/Hy3eQl1fbhHK6ijau1oyt3Rq0P8iUlEJ8JJQiUTapJocPJNtP03gXhzmSdC
	 9Vskua6QGugWczzYtC1DO7H5cx4PfJzvFcNu9gt/iJ7iiRPGY+aieMTDOt4XLWjMX3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443038;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fFWefyEdjzs9vW26eoRPRo4u5xDV56G3zIkEa9JGsqw=;
	b=zPH6L0UFTE2tYTcl6bfzsZhlsK5j0sjDtiMYWxux9NAKHVKZz7PWHEL97SxFzzYMN5YH
	 uRnBXy3413Sx+Zt3Z+4wHdCCCJeVSshcQqQCllqkqPsNb2a2n81cvu97I+UPkj+iPGAND
	 aVzsie7e28ODjsI5RJgUz293IPusw2LeUWHT2rEYbMvuyIxrod6UI3FjQi6YxJ15EEtIy
	 6Za90tTES3DjWS0tnL/McZOHVfXLMNXmm2pZflL29DadKi2HDCvVJM77uS1RiCoogX0t5
	 CBRm0cfAa9VdNpqEOR/vipNkGPTJzYBQi4gex9ojFswoWjKFA1mWc/YaIeN5Xu3sY6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R6MTOCUY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A3F606A31D;
	Wed, 16 Dec 2026 17:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R6MTOCUY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFE111F00936;
	Wed, 16 Dec 2026 17:43:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443038;
	bh=fFWefyEdjzs9vW26eoRPRo4u5xDV56G3zIkEa9JGsqw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R6MTOCUYARxkQrTDojOBsA8FKSlXo9Sf5s1/bt3K3vkNKfFgUZFHa2lHS5aBEkiv0
	 DUz5GPHBGD+LkGu2jILXX4eUcjkC7eLjS6PW9uG2PHUw/S+lOyRfILFpG0pArySRRn
	 bDSoeYKingXBtfwtsukESD5W2ZpVHM+ETaZ18umU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cong Nguyen <congnt264@gmail.com>,
	Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Andreas Kemnade <andreas@kemnade.info>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 251/631] gpio: omap: do not unprepare the debounce clock twice on probe failure
Date: Wed, 16 Dec 2026 15:47:07 +0100
Message-ID: <20261216145300.789355201@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Cong Nguyen <congnt264@gmail.com>

[ Upstream commit f90e53a046cea6eaec0e50efb50a9f3957ba9f16 ]

The debounce clock is now obtained with devm_clk_get_prepared(), so
devres unprepares it when probe fails or the device is unbound. The error
path added for a failing pm_runtime_resume_and_get() still calls
clk_unprepare() on the same clock by hand.

When pm_runtime_resume_and_get() fails and a debounce clock is present,
the clock is unprepared twice. The second clk_unprepare() warns that the
clock is already unprepared.

Drop the manual clk_unprepare().

Fixes: 9df982f1f283 ("gpio: omap: handle debounce clock preparation failure")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
Reviewed-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
Reviewed-by: Andreas Kemnade <andreas@kemnade.info>
Link: https://patch.msgid.link/20261124085231.3696739-1-congnt264@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-omap.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/gpio/gpio-omap.c b/drivers/gpio/gpio-omap.c
index ab5c913f0a3c7..8593b8384042d 100644
--- a/drivers/gpio/gpio-omap.c
+++ b/drivers/gpio/gpio-omap.c
@@ -1470,8 +1470,6 @@ static int omap_gpio_probe(struct platform_device *pdev)
 	ret = pm_runtime_resume_and_get(dev);
 	if (ret < 0) {
 		pm_runtime_disable(dev);
-		if (bank->dbck_flag)
-			clk_unprepare(bank->dbck);
 		return ret;
 	}
 
-- 
2.53.0



