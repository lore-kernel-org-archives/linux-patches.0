Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435641;
	b=fSIus4IfYC+GI1l5LqI1aWCYstkmfzb1tVW7Ie+9XobKzXvtoHyLtZXwkHFk1OxwUjW0
	 N5D5uiHVmECBHsmh0xohqJTp2Hx4aYJYVu1rYxGJQwjSIa0dQmmRtRu3XAEMqUMhy1nd0
	 cF+JQCj+0/NnlKSQ19JTwEoXs6AfFIiK9Ev8oTVdTbGq/kbEeA2bp/VAqvulOd/czj4ka
	 vkbrobcyuKw3ytLMfT4qTp6AtuachKSM1WHkh+j4FZea+OOuyrsd1EkumLPt7kyWRRji1
	 wMXt1UINXzGpOYA1SvJoCtNc3nl7CYWtXvv+xP8FxhxGBEZTqM8vQU69IfpQ5QRzcxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435641;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K8gW4zCJsqZacpQ1eTkxG3uTO7EfAG1AzxuSj5CVXtQ=;
	b=Hv0dEukwLGNdpRtSscYS/BlUGO8jcJtOEtOIRVbeLEBpWAFM0PQQgDhRIMoYIqo/SjLp
	 Y4vPRqlH8hnLUQPLWFSv535KAf//moScb8p901BWp1blkz/2PPNok1AZfB8IrsrxOAj/Y
	 HzTHGeUHJkkxxDhuEklR9LVZVyq4uCf/wyIvkl2jwsiZ81oi8UsQmb44UEPKijBPvQuLq
	 pW1wGiUclAKocOPsd/Tgh0ziz+cqzuhYUoRgDBEmf7JGP/5xp0AKCwf0j+TCYK2xeufj2
	 Wp4rwvEltYl8oUoxsYA/yvzr1SU91DIZmUtRXb8NuOWnR0fpmoCaQ05QCKXRwtFYXDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KIp6pGw1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1382606A320;
	Wed, 16 Dec 2026 15:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KIp6pGw1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB5AC1F00936;
	Wed, 16 Dec 2026 15:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435641;
	bh=K8gW4zCJsqZacpQ1eTkxG3uTO7EfAG1AzxuSj5CVXtQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KIp6pGw1fOa2CWTKaYLptFLzo/1etIBrXB7Fuvg0AACU423B+vv4ijfBj2sa3uBi6
	 vK2y/LPp7Z7PHrCO8h9uOYumL2iQ+vAV3ozw/qNJEbEPgWZ3lbtfd7U83b/3+VQPzH
	 t/U7lPAsOCPjGbVpC9HdwZQq7aKFilTrz1JY1+Z8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alok Tiwari <alok.a.tiwari@oracle.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>
Subject: [PATCH 7.3 0771/1124] thunderbolt: Keep the USB4 port when component_add() fails
Date: Wed, 16 Dec 2026 15:48:32 +0100
Message-ID: <20261216145402.120191293@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Suyuan Wang <stevewong@hust.edu.cn>

commit 65f634533c8eacd6e6e8acb38cd905ce11e765ef upstream.

When component_add() fails, usb4_port_device_add() unregisters the
device but doesn't return:

    ret = component_add(&usb4->dev, &connector_ops);
    if (ret) {
            dev_err(&usb4->dev, "failed to add component\n");
            device_unregister(&usb4->dev);
    }

The port was registered just before, so device_unregister() normally
drops the last reference and usb4_port_device_release() frees usb4.
The function still goes on to set up runtime PM on usb4->dev and
returns usb4 to usb4_switch_add_ports(), which stores the stale pointer
in port->usb4. When the router is removed later,
usb4_switch_remove_ports() calls component_del() and
device_unregister() on that pointer again.

component_add() can fail on allocation, or when binding the aggregate
driver fails. It isn't common, but when it happens the result is a
use-after-free and a double unregister.

The USB4 port can keep working without the component link. Keep the
port registered when component_add() fails, and track whether the
component was added, so that usb4_port_device_remove() only calls
component_del() for a registered component. Otherwise component_del()
would hit its WARN_ON().

Found with a static analysis tool and checked by hand.

Fixes: 5dddb4169284 ("thunderbolt: Link USB4 ports to their USB Type-C connectors")
Reported-by: Alok Tiwari <alok.a.tiwari@oracle.com>
Closes: https://lore.kernel.org/all/20250622140455.2884518-1-alok.a.tiwari@oracle.com/
Suggested-by: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
Signed-off-by: Mika Westerberg <mika.westerberg@linux.intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/thunderbolt/tb.h        |    2 ++
 drivers/thunderbolt/usb4_port.c |   12 +++++++-----
 2 files changed, 9 insertions(+), 5 deletions(-)

--- a/drivers/thunderbolt/tb.h
+++ b/drivers/thunderbolt/tb.h
@@ -311,6 +311,7 @@ struct tb_port {
  * @can_offline: Does the port have necessary platform support to move
  *		 it into offline mode and back
  * @offline: The port is currently in offline mode
+ * @component_added: The port was added to the component framework
  * @margining: Pointer to margining structure if enabled
  */
 struct usb4_port {
@@ -318,6 +319,7 @@ struct usb4_port {
 	struct tb_port *port;
 	bool can_offline;
 	bool offline;
+	bool component_added;
 #ifdef CONFIG_USB4_DEBUGFS_MARGINING
 	struct tb_margining *margining;
 #endif
--- a/drivers/thunderbolt/usb4_port.c
+++ b/drivers/thunderbolt/usb4_port.c
@@ -320,11 +320,12 @@ struct usb4_port *usb4_port_device_add(s
 		return ERR_PTR(ret);
 	}
 
+	/* The port works fine without the component, so don't fail here */
 	ret = component_add(&usb4->dev, &connector_ops);
-	if (ret) {
-		dev_err(&usb4->dev, "failed to add component\n");
-		device_unregister(&usb4->dev);
-	}
+	if (ret)
+		dev_err(&usb4->dev, "failed to add component: %d\n", ret);
+	else
+		usb4->component_added = true;
 
 	if (!tb_is_upstream_port(port))
 		device_set_wakeup_capable(&usb4->dev, true);
@@ -348,7 +349,8 @@ struct usb4_port *usb4_port_device_add(s
  */
 void usb4_port_device_remove(struct usb4_port *usb4)
 {
-	component_del(&usb4->dev, &connector_ops);
+	if (usb4->component_added)
+		component_del(&usb4->dev, &connector_ops);
 	device_unregister(&usb4->dev);
 }
 


