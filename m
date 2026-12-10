Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911540;
	b=zq2pJSQZDKmpN8eVpPy31t5ijPpYSM4o8vtz0hSgBPqG4V7+Yi9QzbACWXe/UOs45bz2
	 zsw93LPovSVziGrYaPSsnK7Gg9A4lLK1YE8tCsRTtdXYv+on3CzAuUi2gAZvd3+ZEX7QW
	 TEirNsAhwW39d3/dBVphLgxbEBvOF3SIDof4KfWcjp22eHnPHdTcer1bQuAYrvTfuoTtP
	 WyroFl4O25Qp11FDz67rE7YNagTueiSSGmZjL8myOpeqh0Qh+DEKLHvSUzypBkf6b8J7K
	 lCHWmU4QyM+EzPMlO44L9XkA1GfNVyUw0Ixi7nG9DokJCws5oXMxqtR69lFV1c4EbiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911540;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4mEqe1G/5r7zDnKTymiFQCei/HAFwr8TYbtbsqZONW4=;
	b=JTS3kC8T7ItYIB9EC3z7drRwTLsm4YbeJA00TmBKIPoFVgjyMcgchgY5ZugVtCuPln77
	 VU4FT1aJxFxP7WJOw6yV6DeqQiyn6c/X0nvBG0ypC6kSSbgP2KXRH8iEt/ldYSNyDPT1U
	 MYrTLrwnwUYG11R+psT5faYQA3ZRL6MTLFjqFZU/NBCbzQd4yW8Fw6DSBeWbHOm0jUjXL
	 tzi2ICh7knfNOfngMyppV8KCrIfqPERqd4pYGljWiEB6bctVJ5pBD2B6ucQURh8r9Myzt
	 7FZBKrMCvLVq7nS1oNLGcOY4ytHvuOzHcMS1N62yQN15C1E/h6tCmJ9Em/jYMFQnPiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y1iOEabK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB183606A32F;
	Thu, 10 Dec 2026 14:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y1iOEabK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CC461F00AC9;
	Thu, 10 Dec 2026 14:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911540;
	bh=4mEqe1G/5r7zDnKTymiFQCei/HAFwr8TYbtbsqZONW4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y1iOEabKR+Tes8dsgBaA8QiCXeEfxh+tJB4UmP9JdSb1ADGovEQLyb3zsaeV0RS9c
	 kEEPXvx8A9VEhzVD5vidoJlxHwu8+XZHplw26xjMYDjhL3b8HwpQMXeFJ//C+Q0Ykv
	 vx1X2uEJnPoq+ZHSSaNe07UoVppyQEml6S2m2cPQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Benson Leung <bleung@chromium.org>
Subject: [PATCH 7.3 503/509] usb: typec: anx7411: zero on-stack alt mode descriptors
Date: Thu, 10 Dec 2026 14:40:50 +0100
Message-ID: <20261210134036.690890445@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

commit 7907f2113796db7ef156911255e18976ec5db83e upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/typec/anx7411.c |    2 +-
 drivers/usb/typec/class.c   |    2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/usb/typec/anx7411.c
+++ b/drivers/usb/typec/anx7411.c
@@ -552,7 +552,7 @@ static int anx7411_typec_register_altmod
 					  int svid, int vdo)
 {
 	struct device *dev = &ctx->spi_client->dev;
-	struct typec_altmode_desc desc;
+	struct typec_altmode_desc desc = {};
 	int err;
 	int i;
 
--- a/drivers/usb/typec/class.c
+++ b/drivers/usb/typec/class.c
@@ -2684,7 +2684,7 @@ void typec_port_register_altmodes(struct
 	struct typec_altmode **altmodes, size_t n)
 {
 	struct fwnode_handle *child;
-	struct typec_altmode_desc desc;
+	struct typec_altmode_desc desc = {};
 	struct typec_altmode *alt;
 	size_t index = 0;
 	u16 svid;


