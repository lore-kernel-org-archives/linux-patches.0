Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916793;
	b=GwaEG/6YkhSwu9MwrnIfVt0VnzkNIIEdsv1AJr+U0aQg0wvmppdBrphw0aFIQZghC65S
	 CXQOlkXudBRdkqdk0sZ906C5+k0LcT5bRiu1bfy/tVWcrb0qDtbV2teYhvaktZeKHKJ9b
	 n3Tl/loog7ifdkR3+DxBvFRDifEhE2cNu7fJTtVYW2nvkOEiC+5lMAcoP+ZHVKT2lQjce
	 AosGtg/1nKUjMy6N2jJGET1VL1T+U86bGWm1lIcE/7hzpefjQwvEtX3BM2p6IRTmHnVk6
	 2VbLGn+WdxUBZvVekr6sa7qZhtvJfGHGBYOISi+0qioaX4RuItAq5o4iT6DYv/OJ+iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916793;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7VKWmnoY52IPuo8Ym2dWwQQyvR0kSCgLDHIHktpVjS4=;
	b=2j9xlKII2FF4ovM1Jv8YyNNWEzCWnuwg2Om/8ISJBHkyWuJnVWey1H/QbC/Og7Pq4l9K
	 IXIaYyGwXajpSbo0Qh/FzVBbmDlH74apqQvQss5R/2xHSOV9KNlPwBm7/qQRa/ZkjZ4k0
	 DNhTdsHCZZPChDEjoRUSUYI9mZwM2tIk3lK0JpBcqOZxtggzLqGGRQIY56nla8U74C4nm
	 h5duRRBi1FIKc7W+uBSSY7dYK9CHsMY1EMsSlz0M615x2vQuxogxu+OBUL9Hno5cj5zYt
	 ARcUR/aaCDPAl20IMffBi6JTh2b+Nt109NizEq3XPexrWRPx6BvrIqWClP7iv9mQRBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R3RPnr7a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE1C606A327;
	Thu, 10 Dec 2026 15:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R3RPnr7a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 801591F00A06;
	Thu, 10 Dec 2026 15:33:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916793;
	bh=7VKWmnoY52IPuo8Ym2dWwQQyvR0kSCgLDHIHktpVjS4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R3RPnr7aQlBc6tKwDrzZJ6my1w6xzVzo+FFiwOFOxELEwjIJCUl+ErR7H9baN0gLS
	 i3Q0G0/P+rhHJcwj/4aJGXeQiqBMoCjrAzPgmxB2YBTWn8zt0sZUgvR0HE54Xp6GBP
	 P4cAe8GKajCpu4fPY6pvVhbapeFwVw0yIwyXV9GI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Benson Leung <bleung@chromium.org>
Subject: [PATCH 6.6 501/502] usb: typec: anx7411: zero on-stack alt mode descriptors
Date: Thu, 10 Dec 2026 14:40:49 +0100
Message-ID: <20261210134036.402014799@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
@@ -551,7 +551,7 @@ static int anx7411_typec_register_altmod
 					  int svid, int vdo)
 {
 	struct device *dev = &ctx->spi_client->dev;
-	struct typec_altmode_desc desc;
+	struct typec_altmode_desc desc = {};
 	int err;
 	int i;
 
--- a/drivers/usb/typec/class.c
+++ b/drivers/usb/typec/class.c
@@ -2149,7 +2149,7 @@ void typec_port_register_altmodes(struct
 	struct typec_altmode **altmodes, size_t n)
 {
 	struct fwnode_handle *child;
-	struct typec_altmode_desc desc;
+	struct typec_altmode_desc desc = {};
 	struct typec_altmode *alt;
 	size_t index = 0;
 	u32 svid, vdo;


