Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441544;
	b=kEwxDjoaOl4PeMUP70vWtJBGGHUrx2CwcKPq4Sr/70Mw2k0pyl8b5s3xpaSq2KvQqVOW
	 Lh+ojtgk1u1u/YQ7OXvBLkX1B1u679fQZ+6oZGvrT+Tko518Y+bdAnSqxg/yVGuVEHPCw
	 z1qCD7l0YcHrC9nOVGyCISKBVdG/gJ0EPnJ4iR10UxmWwCh60bp6OJXcWTVyZ/yDR6rQR
	 aBe7CMfGf1yvENk5DgP87htp/Q9uzc7ST12ak1CiDa9YmMZcm6mrI/lw/3dka0qZiwsMr
	 gwgb4vGk3MmK9/gOnOr51/2GmxLXjWSDmD05ADRrQaCPnPcmdhgBice2p6CqKLm602Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441544;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5YjqWznNiafoDMSY9sQNXzS1VJt9N7cZi1MLH75epVQ=;
	b=cOD37x2ss67Ym2fb9AocBaxziEquIT7hP2CpajqPmqEPuGgJNL0HzOSktdlMANpylx21
	 13VtvxrVs4dSG4ydcGPub4bzsYrdQ9O5xQtr+NOypjKSPqbRQmchSsin/G+R7g+N33VBS
	 J9M3SI/lyf9MUqzo2Ao8JNzZ6kV78As+siceIgALMrc8vqYMXk5qpjfl4tmHVjzgjZdDw
	 OjfRQn2sU+VI5mGYCdy7Qtz/2uLRLGbsGgzRTHBE2gB07w5l4+QdJbviPLE9FyyeBFknz
	 NCm01PMKBqNr4Duqst/EkruKcCEhIAiJeAHJUhLA6HHBfahAzxy0gJMdoskWttXUkgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0wTUgU0d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369D8606A31D;
	Wed, 16 Dec 2026 17:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0wTUgU0d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89BF31F00936;
	Wed, 16 Dec 2026 17:19:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441544;
	bh=5YjqWznNiafoDMSY9sQNXzS1VJt9N7cZi1MLH75epVQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0wTUgU0dc/xSfdEorYs5G7NUTdKWbl4AxN2/H+yhSin3RtzARPwc8IpClB1ozylwv
	 iLwcftplv604y18sd5JGpMeK8G2EyPQe83emPp3DSbv3R4uEhJiFDQQhS6H6fs61bU
	 Jcqdok90IgfeWaWrBdz654sVoo7uG6Ryqn2ufVIw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cristian Marussi <cristian.marussi@arm.com>,
	=?UTF-8?q?Cl=C3=A9ment=20Le=20Goffic?= <clegoffic@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 461/747] pinctrl: scmi: report an off setting as not set
Date: Wed, 16 Dec 2026 15:48:51 +0100
Message-ID: <20261216145318.533065440@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Clément Le Goffic <clegoffic@baylibre.com>

[ Upstream commit f494a7b18275b8c90f0d6885644aaa89fb07573e ]

A get of a setting that is on or off, the flags and the pulls, returned
0 as a value, so every one of them showed as set on every pin. Return
-EINVAL when the platform answers 0, which is how pinconf reports a
setting that is not active.
The input, output and schmitt enables keep their value: 0 means disabled
for them, and the pinctrl based GPIO driver reads the output enable to
tell the direction of a line.

Fixes: eb524cb651b7 ("pinctrl: Implementation of the generic scmi-pinctrl driver")
Reviewed-by: Cristian Marussi <cristian.marussi@arm.com>
Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
Signed-off-by: Linus Walleij <linusw@kernel.org>
[ sashal: Inlined the check in the pin and group getters because pinctrl_scmi_map_pinconf_arg_get() is missing. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/pinctrl-scmi.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/pinctrl/pinctrl-scmi.c b/drivers/pinctrl/pinctrl-scmi.c
index d742214058b76..d4b4601630a52 100644
--- a/drivers/pinctrl/pinctrl-scmi.c
+++ b/drivers/pinctrl/pinctrl-scmi.c
@@ -302,6 +302,10 @@ static int pinctrl_scmi_pinconf_get(struct pinctrl_dev *pctldev,
 	if (ret)
 		return ret;
 
+	if (!config_value && type >= SCMI_PIN_BIAS_BUS_HOLD &&
+	    type <= SCMI_PIN_DRIVE_PUSH_PULL)
+		return -EINVAL;
+
 	if (config_type == PIN_CONFIG_DRIVE_STRENGTH)
 		config_value /= MILLI;
 	*config = pinconf_to_config_packed(config_type, config_value);
@@ -460,6 +464,10 @@ static int pinctrl_scmi_pinconf_group_get(struct pinctrl_dev *pctldev,
 	if (ret)
 		return ret;
 
+	if (!config_value && type >= SCMI_PIN_BIAS_BUS_HOLD &&
+	    type <= SCMI_PIN_DRIVE_PUSH_PULL)
+		return -EINVAL;
+
 	if (config_type == PIN_CONFIG_DRIVE_STRENGTH)
 		config_value /= MILLI;
 	*config = pinconf_to_config_packed(config_type, config_value);
-- 
2.53.0



