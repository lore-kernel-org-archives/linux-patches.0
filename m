Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913691;
	b=mew2VWMtRu2N8rhKlGQCXfEcUg6ONC8iMV96puT3HP7bEdTzehgYW/9rinjUIohEIqfD
	 SMSUDkoUQoJk+QFf0mGkC84i7Y9Yx7fARxPGoAxdqbA2YuOW+4nWqJuaEySoJiPx+JFoE
	 IVCG821Q8pAruzTOYPcryj1eJrps9ML2ACRHCusl9Aq/P7gQJUt9QNvMKiL/lZAV7rw2R
	 FfebcfR6ovofa/2JZ/oPrYbqkV5oTfm8Edyj6u3mFcr3u5AcRZ/xozOszzoEeY6rl2hQo
	 xIEHm6Sgz4l5g5sWWfgpaI2fut/CBwxQUpEbChLIlX4lpZBDC4UIBP2u49p+ZqFLRuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913691;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wBoHBJ6uIVpD24gJ2gCuDuPe3uW0fAPc7oehuCoudy4=;
	b=yQGrQtkuRfuA2SIEkRctBaJYebOeEtF9Knvi1rZ3ZtsKPEsAE96nHsvQwoG5hwBnJF83
	 i4Iowf5KEa39ebzsmZCVnUuVnTgconRddNnITmei3ytM2nCQ8lcRMBYN0Hyfm4CK2eEHY
	 y/7JMQMK5qfz/cmQ1dbF4skektqSwFHvXjckIS98RV0scJgMKasmW7AJB8y6A8xvAGZcW
	 jnZ4K4k4vuoLnyyBiKxrEjkpTeR7GfA7VkmLalYcrr+XtRCAelsXG55O9O4RLPVhjt1Co
	 XuQar5SO0ruoC/FjJ3qlio+959OblSh+veIkWp4SR+N+eZp+02x7568wg6z71O5FUOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ynREtVFJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34DBA606A31A;
	Thu, 10 Dec 2026 14:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ynREtVFJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ABC91F0092B;
	Thu, 10 Dec 2026 14:41:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913691;
	bh=wBoHBJ6uIVpD24gJ2gCuDuPe3uW0fAPc7oehuCoudy4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ynREtVFJMJpwlZmbQJLdoV9ycKga+SZD807bPJhTjC+fsd4h+chlGYKyHsxdfMNKI
	 zIwzXqxrOXdMCyrpIinHcAhgIFAlH1E9L7Ms+uEPMMWKUuAROqkkWQiIsAz3nqIJ0s
	 kn3MsExOeLhKysKlYfO0rAK4g500on+E/c8lTMQQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+aa48b5fe7bfda62d1682@syzkaller.appspotmail.com,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Eric Dumazet <edumazet@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.18 587/588] ipvlan: unregister upper devices outside pnodes_lock
Date: Thu, 10 Dec 2026 14:40:59 +0100
Message-ID: <20261210134046.733983166@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>

commit a8455260b2e9c024d1872ac1c094793d55a7e537 upstream.

syzbot reported the following circular locking dependency:

  xs->mutex -> netdev lock -> pnodes_lock -> net->xdp.lock -> xs->mutex

The pnodes_lock -> net->xdp.lock edge is recorded when
ipvlan_device_event(NETDEV_UNREGISTER) calls unregister_netdevice_many()
while holding pnodes_lock.  A nested NETDEV_UNREGISTER notification for
an IPvlan device enters xsk_notifier(), which acquires net->xdp.lock.

Keep pnodes_lock only while marking the upper devices as dying, removing
them from port->ipvlans, and queueing them for unregistration.  Once the
devices have been detached from the protected list, release pnodes_lock
before unregister_netdevice_many() invokes notifier callbacks.

The port remains alive across unregistration because
ipvlan_device_event() holds the reference acquired by ipvlan_port_get().
The dying flag prevents a concurrent ->dellink() callback from deleting a
queued device again.

Fixes: 35add1093e2f ("ipvlan: Protect ipvl_port.ipvlans with mutex.")
Reported-by: syzbot+aa48b5fe7bfda62d1682@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=aa48b5fe7bfda62d1682
Signed-off-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Reviewed-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20260828164918.451364-1-maciej.fijalkowski@intel.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ipvlan/ipvlan_main.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/net/ipvlan/ipvlan_main.c
+++ b/drivers/net/ipvlan/ipvlan_main.c
@@ -827,7 +827,6 @@ static int ipvlan_device_event(struct no
 				__ipvlan_link_delete(ipvlan->dev, &lst_kill);
 		}
 
-		unregister_netdevice_many(&lst_kill);
 		break;
 
 	case NETDEV_FEAT_CHANGE:
@@ -878,6 +877,9 @@ static int ipvlan_device_event(struct no
 
 	mutex_unlock(&port->pnodes_lock);
 
+	/* Avoid invoking nested netdevice notifiers under pnodes_lock. */
+	unregister_netdevice_many(&lst_kill);
+
 	ipvlan_port_put(port);
 
 	return ret;


