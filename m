Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385440;
	b=Sl9kThskWr00YUK1MNQiybTIydZ/j3gs4dKASAsz2+kaD/pfIQEuLWr/s9Kr9CuCUmaT
	 Ik+s5EgrAX/+wTbIUqhLNX1Tcm8IxFeO4GQKXyjLcQGWIy1I0B/oCJX8a/bx0i8qydqbx
	 vhV2XwzOdeFBxakOnraO9C4C7twCcCelMoz8Zlegx/UwfpJ26BTbJ6mD2iocwPoKq2klH
	 v65F69iaC685hGLCcLqUdEE1cqqml91BylwZLM3bmXE293MLR2GNqqN43Xg4lVc21vAka
	 01q/2XKMUYdYT0rylIUD7L+9ce4qe0iQ0XBetlTsUTIHLnI6YQX9BqACrbFkzSpS+HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385440;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kYjoElRwljsbCEYOHlT1dgKWCihppVKG4x5/y8H6jAU=;
	b=dPSSM/Jw9A8XWkrrEOUSVABC55tA8Wne2kIk4TGyp833cowYDqeb+dNTAW3tmU79nTX5
	 zWvfD5Uc0KfPSa0udWtA7FxPsT5aPQHIN3QvqUnpjr0BR+1yiIwjaNxc9aNtfPtfltJR5
	 CrFw700CG/TCo6P99GI7xXNeQEkK8nY6FZ7KjFkr1LJw+nEe+D+Srx8zIcBM7q3UPF74Q
	 OfBCtzV7alScJkMhwxAkvRp1zIgQmuu6jRFWUia7vRzlBqlHqqXKacNnJxrLBeRRZeXKO
	 Myr3XbudUldId0mxhJx860qLFPstj4uODARI9Havgg8MMv7tNglAKLKNkKHeOGWRqjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IgonDq0L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A16A606A337;
	Fri,  4 Dec 2026 11:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IgonDq0L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D2001F000CE;
	Fri,  4 Dec 2026 11:57:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385439;
	bh=kYjoElRwljsbCEYOHlT1dgKWCihppVKG4x5/y8H6jAU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IgonDq0LfDk4O0S/f73QhtIGSg1/kO3z6uAQQoUUv79JuSTJzrTGYJ1D1blt5Wqie
	 abDy9njbugxrXe9vL/OeeNmffGlhFEtbEdcwrVVLO8CYh4gx6U4Wip+obIFsBcatZt
	 yYVhlfkkXYbiCod/JVFBPbNkApfpLMsnOoBlRoX4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pablo Mazzini <pmazzini@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 0558/1167] hwmon: (sy7636a) fix negative temperatures
Date: Fri,  4 Dec 2026 18:59:45 +0900
Message-ID: <20261204100716.584988445@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Pablo Mazzini <pmazzini@gmail.com>

commit fc8519fab34e162b0c29dacccf73031820878917 upstream.

The thermistor readout is a signed 8-bit value in degrees Celsius.

Fixes: de34a4053250 ("hwmon: sy7636a: Add temperature driver for sy7636a")
Cc: stable@vger.kernel.org
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Link: https://patch.msgid.link/20261108093602.329554-3-pmazzini@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/sy7636a-hwmon.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/hwmon/sy7636a-hwmon.c
+++ b/drivers/hwmon/sy7636a-hwmon.c
@@ -29,7 +29,7 @@ static int sy7636a_read(struct device *d
 	if (ret)
 		return ret;
 
-	*temp = reg_val * 1000;
+	*temp = (s8)reg_val * 1000;
 
 	return 0;
 }


