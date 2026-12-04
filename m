Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382177;
	b=oviq1rZu8aBVvme8vwjBW7NqO+g3HIjpFiR+4aW6qjVzOkDfdB5cskFtzFBDG14pRtVL
	 iRNozx0qs4Nh5YptBphOMdCXadkLTv4/VuTJdm5L1BYkUvYUqX0P7pjuDYUcsDX4/5NaY
	 tnZf3d9YJDdtBhBMJIkKbg/AM8rTZnSciYqjGv3QUorAENcYW3EY0mfetQ7zjG8Bp9H7o
	 HD693LKGTi3cOduJIwNIIfxwqHSw8AyXVMdmywsaQI+NDzo7SzTydxVmDEdqfYbrbqllX
	 eF7Bw9S4wToDromBxN89+qRi1S2lgBXmKQ3uEvnk7pSv+WxpCB+jPZXEanR4WZXLRkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382177;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b/otssvM1xt2dtOQGPM8/gdRGJSNuuWu/EfE+VfhAt0=;
	b=hMq8HHF/ShqzFfl/alKkH1qjd1VEiUkfuto9xFFTU21y494LGKaDWvmNaBFY8mGtit/f
	 4I7uhyFUyEXSRQyGeBdVMAeLfUMUqXvXVnRi6j+KwEYsAXVLGOyt1xzZaakKJ/xB/9eTR
	 70wgbJ02l/E/VME69TIgrnKs1xsdGvDLEgPY5MS3snLe+ObRkpUSDW4OAFdtprdat+x3t
	 iY8KhEtwDf0Lb8WlhI24uJ0b5ubHj4QOsQ5SGNPiFF/BXK85LeshS0WE5w4R7YibjpRq3
	 AHOyuaNnRlGw05om4ovFip5oZ4o8Gi0dL7snn7G3L1GwNO2Z4CbOyZc8YCf4GyCv6Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FZEbQT+b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB31606A322;
	Fri,  4 Dec 2026 11:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FZEbQT+b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 393631F000C2;
	Fri,  4 Dec 2026 11:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382177;
	bh=b/otssvM1xt2dtOQGPM8/gdRGJSNuuWu/EfE+VfhAt0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FZEbQT+bmJ9uETvv0LN/r52KsDYaZNzyV2+P5yZ6KBLuV2MBNBLmmZCeartBSFHAB
	 Wpb58UdQvye9Bc3ijMJxvnjU2iS/yV9ETZgSTwusOAEYLtyUz3l7pudfmqwAp6vDwp
	 kwOkOyiQ623E138fZKGWI6ms7mEYm5LYbkBZ4Ud8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mika Kahola <mika.kahola@intel.com>,
	Imre Deak <imre.deak@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 6.18 342/703] drm/i915/ptl+: Add TypeC HPD pin selection for port B
Date: Fri,  4 Dec 2026 19:04:01 +0900
Message-ID: <20261204100636.884568133@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Imre Deak <imre.deak@intel.com>

commit 899f7dc007391b8e3fd514b30645cdb263970db3 upstream.

Handle the TypeC PHY on port B case while mapping the port to an HPD
pin. This prepares for an upcoming change that will set port B's PHY
type to TypeC on PTL+ platforms with an eDP panel connected to a TypeC
PHY.

Keep the existing port >= PORT_TC1 case and its HPD pin mapping for
DG2, where PORT_TC1 has a non-TypeC PHY.

CC: stable@vger.kernel.org # 6.14+
Reviewed-by: Mika Kahola <mika.kahola@intel.com>
Signed-off-by: Imre Deak <imre.deak@intel.com>
Link: https://patch.msgid.link/20261029113017.618286-5-imre.deak@intel.com
(cherry picked from commit 0f35ced2b44db21527cdb80065e80693fb0ab563)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/display/intel_ddi.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/gpu/drm/i915/display/intel_ddi.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi.c
@@ -4918,6 +4918,8 @@ static enum hpd_pin xelpd_hpd_pin(struct
 		return HPD_PORT_D + port - PORT_D_XELPD;
 	else if (port >= PORT_TC1)
 		return HPD_PORT_TC1 + port - PORT_TC1;
+	else if (intel_phy_is_tc(display, intel_port_to_phy(display, port)))
+		return HPD_PORT_TC1 + intel_port_to_tc(display, port) - TC_PORT_1;
 	else
 		return HPD_PORT_A + port - PORT_A;
 }


