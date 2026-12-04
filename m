Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385685;
	b=uRtGiHgQxn8efNAqNLdNuObSysd1UkL6VZmMiDwOJjKXK8fFKm9NhdBVjIUClaP8O+uV
	 End+Eb3Gj0TIsT6KuIxLhzIAbEXvzNF6wajg8+daLMMu+sOfvYMAZqrMxLx9FKxb6CuCs
	 fNHNEe8auGduPFTyTqivEiDH+ZKmJwKUIL+8OSzPvTZ7dneOGHNAjAuMErHpNKxohMboL
	 wGX5eSCcoDmGdyhv9ShPt/dLkjBhTVzq9IYQCgGa9OiyZRAXBHnQhtO4eULpBf48aMNln
	 ang5IIpspSVabA1m53Tudw+WPRI0331nV8LgV0euHLExv9DtYNtdh3JsBOcTAgemCNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385685;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VS0FEkMmBmBW/0VmaIBIRXnyFBufiVA5OX9UF59i13s=;
	b=a7IqOHxt5pdjLG9jGcLQHP1MpYXxfVlk6O0mq0y9EMg10yklHwKtP+Lq8MpBrQsUGW3l
	 LwjtZdmiJyMjwVDrt53q6K6WNr8xJw1DlUNPFZMW8PghtxXBTQK8mSSIeYHhyFvaavhpe
	 JfxK/eT0JWunrNPGN5nXzKXxTHSfJa0Ylnq9/9RQtqOEEeV0KauzlFicr6blChTS5/zW6
	 STcjwfCyso9xudVfVFTRoL5fM3Phez3guHPMk8ZUD/X54wekJSfQ01HXW43AzRwZqW1ny
	 O+HICH86enkcLtQJ80vnp1sulmW95wOwoKkX7N9Ojk+EvoX4zt3d+Cst4WQF4bNRw8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a6vBpb4E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38FC6606A322;
	Fri,  4 Dec 2026 12:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a6vBpb4E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5C5F1F000C2;
	Fri,  4 Dec 2026 12:01:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385685;
	bh=VS0FEkMmBmBW/0VmaIBIRXnyFBufiVA5OX9UF59i13s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a6vBpb4Em925U7BXD28JyVnaSCH2pSn8vXIDnYPaN6tO8AhUUsD6iMxO1St/JB99r
	 gJH3gt9FmRaLjXAQG18mnfbHswmJonj1CxUWdziWosqC4cnwUE+lbowmljTTnfbsXu
	 HLrWWrujtLxForqTNfEzeWftqDk9kutbt0lWoRPA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+782b2f1063e38ba8fa6e@syzkaller.appspotmail.com,
	stable <stable@kernel.org>,
	Brian Ellis <brianellis@gotenna.com>
Subject: [PATCH 6.6 0651/1167] usb: gadget: u_serial: fix NULL deref in gs_close() after failed open
Date: Fri,  4 Dec 2026 19:01:18 +0900
Message-ID: <20261204100719.016034510@linuxfoundation.org>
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

From: Brian Ellis <brianellis@gotenna.com>

commit ea6cf69ad03c8d85138830c0d2c3b946b5ae231d upstream.

gs_close() opens with

	struct gs_port *port = tty->driver_data;
	...
	spin_lock_irq(&port->port_lock);

and never checks port.  gs_open() assigns tty->driver_data only on the
port.count 0 -> 1 edge, so any failure earlier in gs_open() leaves it NULL,
and tty_open() calls tty_release(), and hence ->close(), when ->open()
fails.

syzbot hit exactly this on arm64.  Fault injection failed the kfifo_alloc()
of the write buffer in gs_open():

   __kfifo_alloc_node+0x10c/0x208 lib/kfifo.c:44
   gs_open+0x144/0x514 drivers/usb/gadget/function/u_serial.c:636
   tty_open+0x404/0x89c drivers/tty/tty_io.c:2137

and the tty core's close of the failed open then took port_lock through
the NULL port:

  BUG: unable to handle kernel paging request in gs_close
  KASAN: null-ptr-deref in range [0x00000000000003a0-0x00000000000003a7]
  Call trace:
   spin_lock_irq include/linux/spinlock.h:372 [inline]
   gs_close+0xac/0x65c drivers/usb/gadget/function/u_serial.c:698
   tty_release+0x2c4/0xffc drivers/tty/tty_io.c:1745
   tty_open+0x46c/0x89c drivers/tty/tty_io.c:2146

Return early instead.  There is nothing to release when the open never got
far enough to claim the port.

Unlike the check reverted by commit f6c7bc4a6823 ("Revert "usb: gadget:
u_serial: Add null pointer check in gs_start_io""), this is not hiding a
race: the tty core calls ->close() for an ->open() that failed by design,
so driver_data is legitimately unset on that path.

Fixes: c1dca562be8a ("usb gadget: split out serial core")
Reported-by: syzbot+782b2f1063e38ba8fa6e@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=782b2f1063e38ba8fa6e
Cc: stable <stable@kernel.org>
Assisted-by: LLM
Signed-off-by: Brian Ellis <brianellis@gotenna.com>
Link: https://patch.msgid.link/20261013-u_serial-gs-close-null-v4-1-9ea038501994@gotenna.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/u_serial.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/usb/gadget/function/u_serial.c
+++ b/drivers/usb/gadget/function/u_serial.c
@@ -679,6 +679,9 @@ static void gs_close(struct tty_struct *
 	struct gs_port *port = tty->driver_data;
 	struct gserial	*gser;
 
+	if (!port)
+		return;
+
 	spin_lock_irq(&port->port_lock);
 
 	if (port->port.count != 1) {


