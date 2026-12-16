Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444302;
	b=EXYaPvnmZS9wg8+v6jrS6SHwAFNuEKFxKuAE0+Gaf9Jv31sBxEMdHx78uxu5uavUJ1g8
	 O/2/wUbIDoknO75CmiWsP/A8LrfqlkaV64bIxqj3OKooWs7xEMnLijJ3X5sQvTUNpqsgO
	 qTt2A4IT7JvIRCGgyxq19UvklskSL3CdshzyZ7brMPE+Smdfn+VU2TbOOk7deOlog8S2F
	 jqzkCjfazGgYMHoeI4z4E+Gb7/KyPNjhlGpXEByBab3B69rwdAikDvxtYi78/QVo7+3Py
	 Mb/7a/lJ3OT4xDA9uBGvN+mnPWsU2+CxzqwE6qSw2qzjwR3q8uwS5Ocu6md0qLuHnFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444302;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ci/c7VaT4aS/RSfWGE+dFz2f46H8lwy34saWCaSizyo=;
	b=k9J+shZibmCGVj36qHQt8vIt0DZ+Xvh7bVRT85e/k4w5Cv8Xree8coifKZlSN7SvTuIR
	 uailv6rYRvOLKyttGEQgHndij19WELFWUWEmTqWeb1AJqHmwu/itgEUd2No0KVgSoThOJ
	 jjqbJ8emZcFGPuMSm7kZ1xIuu7iGA3gw4+TNYwOMg6XokwsMfZ8yqoC8F81pA7NXxgfFr
	 SHEcT/hx+XZd8X/8eq4Q5ILkArHE6hIVE90lu/4fZSVwNTm2to5ZMrC8teN1NcWGM7sTm
	 NvN7DwBbueaDOTdsKypuSnDjIPQwR60Zu6CiZRBhp97zxSMnam1bd+1N0XPQR/S9uhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Hp449vJ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA760606A6AF;
	Wed, 16 Dec 2026 18:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Hp449vJ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE70F1F00936;
	Wed, 16 Dec 2026 18:05:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444301;
	bh=Ci/c7VaT4aS/RSfWGE+dFz2f46H8lwy34saWCaSizyo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hp449vJ2+zqGQFu12xULrouZAohkyCQdj/W+XVgzAuc+KY7KQyBohwididGZEpzzE
	 trzD/5sU7BGCqhjXr6/vABhyLmrjIJz3uzGoUsA3CZklHwQmG+++9F9nKTXcFWoQZj
	 7fUpoYG8bNpFNWloFTEdM7vC6lcrV/X8OtaG0obg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Benson Leung <bleung@chromium.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 064/540] usb: typec: anx7411: zero on-stack alt mode descriptors
Date: Wed, 16 Dec 2026 15:45:21 +0100
Message-ID: <20261216145247.906291233@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Josef Bacik <josef@toxicpanda.com>

[ Upstream commit 7907f2113796db7ef156911255e18976ec5db83e ]

typec_port_register_altmodes() and anx7411_typec_register_altmode() fill a
struct typec_altmode_desc on the stack member by member: svid, vdo, mode.
typec_register_altmode() reads three more members:

 - inactive: a port alternate mode is registered with active = !inactive.
   If the byte of stack garbage is not 0, the mode starts disabled and
   typec_altmode_enter() refuses it with -EPERM until somebody writes to
   the "active" attribute of the port;
 - mode_selection: the DisplayPort and Thunderbolt drivers enter the mode
   on their own only if it is false. For the partner alternate modes of
   anx7411, garbage there means that the mode is never entered;
 - roles: decides what supported_roles of the port alternate mode shows.

typec_port_register_altmodes() is what tcpm and anx7411 register the
alternate modes of their ports with.
CONFIG_INIT_STACK_ALL_ZERO=y hides the problem.

Fixes: 183b194d8fb6 ("usb: typec: Make active on port altmode writable")
Fixes: be727d400066 ("usb: typec: Introduce mode_selection bit")
Fixes: 7b458a4c5d73 ("usb: typec: Add typec_port_register_altmodes()")
Cc: stable <stable@kernel.org>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Reviewed-by: Benson Leung <bleung@chromium.org>
Link: https://patch.msgid.link/20261027-llm-usb-v1-13-b9751ddb9c7c@linuxfoundation.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[ sashal: Adjusted context in typec_port_register_altmodes(), which still declares altmodes_node next to child here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/typec/anx7411.c | 2 +-
 drivers/usb/typec/class.c   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/anx7411.c b/drivers/usb/typec/anx7411.c
index 02d6e44c94810..6e38c9602ef64 100644
--- a/drivers/usb/typec/anx7411.c
+++ b/drivers/usb/typec/anx7411.c
@@ -551,7 +551,7 @@ static int anx7411_typec_register_altmode(struct anx7411_data *ctx,
 					  int svid, int vdo)
 {
 	struct device *dev = &ctx->spi_client->dev;
-	struct typec_altmode_desc desc;
+	struct typec_altmode_desc desc = {};
 	int err;
 	int i;
 
diff --git a/drivers/usb/typec/class.c b/drivers/usb/typec/class.c
index 95a026d3a0664..cb5950cdea4f1 100644
--- a/drivers/usb/typec/class.c
+++ b/drivers/usb/typec/class.c
@@ -2139,7 +2139,7 @@ void typec_port_register_altmodes(struct typec_port *port,
 	struct typec_altmode **altmodes, size_t n)
 {
 	struct fwnode_handle *altmodes_node, *child;
-	struct typec_altmode_desc desc;
+	struct typec_altmode_desc desc = {};
 	struct typec_altmode *alt;
 	size_t index = 0;
 	u32 svid, vdo;
-- 
2.53.0



