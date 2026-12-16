Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442135;
	b=x1MLmE/lBvP6jiJk3PImB9aOYeFs8sBuWeUk3+Bo7D4ZadVxAuLA1gLPRaZydcBd33R/
	 u4WOKkKTo7OHWOerlWfWAEJfKU531ETpUxXM1hLSD9DMa44SNNk6LtTcIgRcck8xMGt7u
	 IwGJLXfpmO7u0eUOJnngLjClNup8RZukjLCAdenOEAY+q5sL7AqkirbKiFjAgTUF1lda6
	 hCV/z5HENUZK2N5Maeu31iyYcrFuC4KZa5YZ2gQbbVglibYs0QOoqQ5VDkaXNmUuj7nWD
	 u15oA/vIhlBTMuq31/LfiVz6T2Uea+sFdVKWccvdnSqCMv8zkud1js61Md2Xzg2iSgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442135;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5MMkA4GqOKtZyeUvvC0WcP+D50xhnogNsy+yC3n+iE8=;
	b=ZrbZZKfiqwwhjAM+8cPmRb/oDM/zTpLYSj575yAW6Q6dyBfzXgiCJAGAeffZdwufLO91
	 EiE/XJUPOhkdbB+OartCooBxdWZJg1fOkWlcsX27Hwgx/gn1aIaJsSPGsaVyJ/hHeWKL6
	 llIOkiB8xVtLKhZYxTHR4eLgyHCfvm/KmteYVtcNmVj3PzJFWvAcPOFpmH5bILlg/0cAJ
	 rAoeNkFlTSTYzTmUyVLyaWnnWGiTfefuWnioAhh/jps6wyOglE2pytBK1oxa6zDAk6LF7
	 m/P8CP6QBGxx3fbb1bI+LoAaiPbvbJi/8ESA+bnWz+jT2NiKOdphTLnTI7a4cPdl2kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=boGpoZIu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66476606A31D;
	Wed, 16 Dec 2026 17:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=boGpoZIu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA8B11F00936;
	Wed, 16 Dec 2026 17:28:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442135;
	bh=5MMkA4GqOKtZyeUvvC0WcP+D50xhnogNsy+yC3n+iE8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=boGpoZIuMAG776GJpq99OvJB/rzi/w0Cb/IEF0dJAmsV+edSOAabnpnJ7lDh56/qH
	 8VxXcL5NqAVGJH78pOryJ4/kvZ6JoQKT2Vg1joncE/MW4G3IzgkJc5Fc+ZpXYdtcL9
	 CWkwQLn3/FL1CfkTrLl9xHtOFqVBqIA/JcCF6bjQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.12 634/747] Input: applespi - disable touchpad registration work on removal
Date: Wed, 16 Dec 2026 15:51:44 +0100
Message-ID: <20261216145322.604555705@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit 22b19cf2f74af7e7135d2421b85c63b69bca3d3b upstream.

applespi_probe() allocates its driver state with devm_kzalloc_obj() and
initiates an asynchronous touchpad information query whose completion
schedules applespi->work to allocate and register the managed touchpad
input device in applespi_worker().

applespi_remove() disables the ACPI GPE and drains in-flight SPI writes
and reads, but never disables applespi->work.  If a touchpad info
response scheduled applespi->work just before applespi_drain_reads()
completed, applespi_worker() can run during or after devres teardown,
corrupting the device resource list via devm_input_allocate_device() and
dereferencing freed driver data.

Disable applespi->work synchronously after applespi_drain_reads(), once
no further SPI responses can schedule it.

Fixes: 038b1a05eae6 ("Input: add Apple SPI keyboard and trackpad driver")
Closes: https://sashiko.dev/#/bug/linux-bb2fd773-6c20-468c-a092-6814f008077f
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261127145209.2884170-3-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/keyboard/applespi.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/input/keyboard/applespi.c
+++ b/drivers/input/keyboard/applespi.c
@@ -1854,6 +1854,7 @@ static void applespi_remove(struct spi_d
 	device_wakeup_disable(&spi->dev);
 
 	applespi_drain_reads(applespi);
+	disable_work_sync(&applespi->work);
 
 	debugfs_remove_recursive(applespi->debugfs_root);
 }


