Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440070;
	b=s7NxbLYHr4pzQfm6rr3hbaFPLI5rlSC/mIROSw1vkJTXukGKdwCAO2spelindbPUZWYG
	 Nac7REGTbfEuwP+hxAn72vS+uGiy6VhbMBKD01nAfW4/sJ8Ia55GeXMjGojQuGSiS6PZ7
	 urscz2i2vPJw3XWm/Vf/9c05C7sEocBYx2bB8VTmWxx0GklYj9qNXKcmYBsdRgWzSDwvL
	 wjPiWTZlHzrxjPW/z3kP7n1vWtr4FZMZLuD4ZHbWGlvKsQNJ9HyEAnJDLI/fSi/XwBsEc
	 mvMenyF6d20Rk8j7y0MD6jLyRWbdL8upRhT9LHb9KRcGNhvq5GwsOIXteqdljJA2DLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440070;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fmJKcsQvtvTasZVSdff+T86Bok7AH+CvDSBM4c+IIIA=;
	b=1NnyzBsJzSLEyrk0NEW/e79JP87iwM93SXDzgXHYTocsYyndDAIbCmoFv8l5qdahNcKF
	 BYWM6hKVer6Qwkf/iYRvunnrjd/5bb2FFE3WAfqUyPR15FYpwtlt4YpL/krzaJOsa54Nn
	 PY1vWHu/831xwogAWEVsn1tGA9ZDitpm2jMFY6nbeQS+YnM/T9nhDMNvzbmboyWZC7Abj
	 M6oPZMG5Ufz1Nc5RC5ZzBS0JdpSHQek8rdzWVMuUJeIz6eBvJniP6A8+2Qg+WHp43ASGj
	 rekplY3k3R6BUl3MRDlicEZFdfgm00eFBeLuyxLAwTuCNMIhHzPtQCa7DccjBarx+2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RdNltE5S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71777606A326;
	Wed, 16 Dec 2026 16:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RdNltE5S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA90C1F01567;
	Wed, 16 Dec 2026 16:54:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440070;
	bh=fmJKcsQvtvTasZVSdff+T86Bok7AH+CvDSBM4c+IIIA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RdNltE5SUMRbNeu8ZviDS5DpbbilTo0SReNXaqcfTLvRkZCUiegMt12rQavxoM/9R
	 Hn39HIV2I9sR94aPwx5GvEwTJoRuZDnqPtQu9T2iKn1rRZG8eWCZifBLzpSSiAFdMc
	 gNJbaAXpNlSNsx3YyldeC1DPaYaZf86VJwFHVYJ8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mahdi Yari <m.yary16@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 885/986] usbnet: dont lose rx mode updates that arrive during set_rx_mode()
Date: Wed, 16 Dec 2026 15:52:24 +0100
Message-ID: <20261216145350.169358068@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Mahdi Yari <m.yary16@gmail.com>

commit 90184cf628a974db485023fa033338c56cfb51c7 upstream.

usbnet_deferred_kevent() tests EVENT_SET_RX_MODE, calls the
minidriver's set_rx_mode() and only then clears the bit. set_rx_mode()
may sleep in a control transfer. If the rx mode changes meanwhile,
usbnet_set_rx_mode() sets the bit and requeues the kevent, but the
trailing clear_bit() wipes that request, so the rerun finds the bit
clear and the new filter is never sent.

This was observed on a machine in real use: an OpenWrt router whose LAN
port, an ASIX AX88179A (0b95:1790) on cdc_ncm, is bridged with a WiFi
AP. After boot or a USB replug, WiFi clients could not reach hosts
behind the USB port. The bridge enables allmulti and promisc while the
first SET_ETHERNET_PACKET_FILTER is in flight, and usbmon shows that
request as the only one, without promisc:

  S Co:1:009:0 s 21 43 000e 0000 0000 0

so the adapter keeps dropping unicast for other MACs. Setting promisc
by hand afterwards (ip link set eth1 promisc on) sends 000f and fixes
it. The cause was found by reading usbmon traces and the code, with
the help of an AI coding assistant (Claude), which also helped write
and test this patch.

Reproducing it needs no kernel changes: add the cdc_ncm port to a
bridge, replug the adapter (or reload the usbnet modules) and watch
usbmon for "s 21 43" requests. The race does not hit every time.

Clear the bit with test_and_clear_bit() before calling set_rx_mode(),
so a request made while it runs is handled by the requeued kevent.
No retry is lost: the bit was already cleared whether or not
set_rx_mode() succeeded.

test_and_clear_bit() is fully ordered, but the set_bit() in
usbnet_defer_kevent() is not. On weakly ordered CPUs a kevent that is
already running could see the bit before the rx mode change behind it,
such as a new multicast address, clear the bit and send the old
filter, and the requeued kevent would then skip the update. Add
smp_mb__before_atomic() in usbnet_set_rx_mode() to pair with
test_and_clear_bit(). It goes there rather than in
usbnet_defer_kevent() so the other events are unchanged.
usbnet_defer_kevent() starts with the set_bit(), so no access sits
between the barrier and the atomic.

Tested with that reproducer on the same hardware (Intel Atom x5-Z8350,
AX88179A on cdc_ncm) running OpenWrt 25.12.5, kernel 6.12.94, with
this change backported. In runs where the race hit, the unpatched
kernel never sent promisc (4 of 4 module reloads) and bridged traffic
failed. With the fix the requeued kevent sent it (3 of 3 reloads, 2 of
2 replugs) and bridged traffic worked. Those runs were without the
barrier, which compiles to nothing on x86. Not tested on a
weakly ordered CPU, not run-tested on net and not tested with kernel
selftests. On net, usbnet.o builds with W=1 for allmodconfig and
allyesconfig without new warnings.

Fixes: 1efed2d06c70 ("usbnet: add a callback for set_rx_mode")
Cc: stable@vger.kernel.org
Signed-off-by: Mahdi Yari <m.yary16@gmail.com>
Link: https://patch.msgid.link/20261203111359.36444-1-m.yary16@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ This tree writes "test_bit (" with a space, so the old lines of the
  last hunk differ from upstream. The added lines are identical. ]
Signed-off-by: Mahdi Yari <m.yary16@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/usb/usbnet.c |    8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

--- a/drivers/net/usb/usbnet.c
+++ b/drivers/net/usb/usbnet.c
@@ -1162,6 +1162,10 @@ void usbnet_set_rx_mode(struct net_devic
 {
 	struct usbnet		*dev = netdev_priv(net);
 
+	/* order the rx mode change before the bit, pairs with
+	 * test_and_clear_bit() in usbnet_deferred_kevent()
+	 */
+	smp_mb__before_atomic();
 	usbnet_defer_kevent(dev, EVENT_SET_RX_MODE);
 }
 EXPORT_SYMBOL_GPL(usbnet_set_rx_mode);
@@ -1170,8 +1174,6 @@ static void __handle_set_rx_mode(struct
 {
 	if (dev->driver_info->set_rx_mode)
 		(dev->driver_info->set_rx_mode)(dev);
-
-	clear_bit(EVENT_SET_RX_MODE, &dev->flags);
 }
 
 /* work that cannot be done in interrupt context uses keventd.
@@ -1281,7 +1283,7 @@ skip_reset:
 	if (test_bit (EVENT_LINK_CHANGE, &dev->flags))
 		__handle_link_change(dev);
 
-	if (test_bit (EVENT_SET_RX_MODE, &dev->flags))
+	if (test_and_clear_bit(EVENT_SET_RX_MODE, &dev->flags))
 		__handle_set_rx_mode(dev);
 
 


