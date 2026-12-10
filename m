Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911129;
	b=kJcblFyU+IW0UtpKiWeGYVUSamkEymc1JB8lBYFNDUoLFdXy6v/r8DAFlz1ItLQueTtr
	 k8u7A2gaPrdQzZEjJUKeXginHIuEyViYa8TsgVdB8YrI6Ad7DIqst5wTdbqEqBD1BWXJr
	 ZyPegIzJRSvExLYLnN46YpkL6Qk21QQra9ZXcsjbOm6SU5DPCrq/XZPC4efpjREBMt3Hx
	 FN2HNmyXwft33ruAYhEOpTrT+ZH8pfcw0BzXtFVBTY/GcnQvG6tYYFMnSqFoo0mF3G269
	 UzJ+VCCZdUwdT4JbQPOA6QztwiYMMZ7x/Ku66CAnrOa0MIew78LAvkEDJQTsuyT31ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911129;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r1CR98tMkHpW1ohMsPnWrhgHM8AvT5ero/r1JIJfg7E=;
	b=rIqGPT1c6mi39qpDHvAS46end3mDMGq5e0Fkw5bSDQxJ9cve4bbNDZ0/oLTrIjYn1haE
	 ScDTp204MG53VDLZBFu/PqIsfBGPTOGr92zJ70CGTup3Rz+DAyh9Ahq9A7pZ0I9fZg5o0
	 zz1ghYpuw43j1S+V8kfKkpJctAUME3Q1RHG4Hez9AN/1iINWFQz/aQ6J/8d2ubfNukYZK
	 Sm2k2qq5gaZ8nrXfUAUurOKkNY3EneTvM2iYKH0F0BxOm65AoJJVb+8RP6KmHG+BBUccj
	 xDRZTgRZkkla9z/aQiNQ8L8gVvMvoCLnwVm2+yMnH2UsXr3J4mF8bZrp5v/J5a1jHTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AeGXxcG3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C6FC606A31A;
	Thu, 10 Dec 2026 13:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AeGXxcG3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 951B31F0092B;
	Thu, 10 Dec 2026 13:58:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911129;
	bh=r1CR98tMkHpW1ohMsPnWrhgHM8AvT5ero/r1JIJfg7E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AeGXxcG3sQtpohkAkSXCW3IuvSRSlmjmgnJtWUki2ulEXATenjOmpydI7sactk6RI
	 Ay9Yu9RX2ZshzYy/WH26F0SPpF9ycfLme/uPreKCgC6btF3NuQpAi7HkjK04YGef+v
	 CKqGQlCn0+OgHBoDd2hUhsiSFJU7ogN/fKoaP1M4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Stellman <astellman@stellman-greene.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 356/509] nvme-hwmon: clamp threshold input before Kelvin conversion
Date: Thu, 10 Dec 2026 14:38:23 +0100
Message-ID: <20261210134032.781438776@linuxfoundation.org>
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

From: Andrew Stellman <astellman@stellman-greene.com>

[ Upstream commit d647c9807cc0b0d3ae6fc4258ee473bb326603a7 ]

nvme_set_temp_thresh() calls millicelsius_to_kelvin() before clamping
the value. From reading the code, an input close to LONG_MAX
overflows in that conversion, so the clamp then programs 0 K instead
of the maximum.

Clamp the millidegree input before converting it.

Fixes: 52deba0f02a9 ("nvme: hwmon: provide temperature min and max values for each sensor")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/hwmon.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/hwmon.c b/drivers/nvme/host/hwmon.c
index 406203d8b9adb..fd5aea5c5d9a8 100644
--- a/drivers/nvme/host/hwmon.c
+++ b/drivers/nvme/host/hwmon.c
@@ -43,6 +43,8 @@ static int nvme_set_temp_thresh(struct nvme_ctrl *ctrl, int sensor, bool under,
 	unsigned int threshold = sensor << NVME_TEMP_THRESH_SELECT_SHIFT;
 	int ret;
 
+	temp = clamp_val(temp, ABSOLUTE_ZERO_MILLICELSIUS,
+			 kelvin_to_millicelsius(NVME_TEMP_THRESH_MASK));
 	temp = millicelsius_to_kelvin(temp);
 	threshold |= clamp_val(temp, 0, NVME_TEMP_THRESH_MASK);
 
-- 
2.53.0



