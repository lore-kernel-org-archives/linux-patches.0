Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913302;
	b=xKsRR6S3inNhPXolOmHgr8sjAfe9IoTTuEeMOaoO3DwWtcPGStroofMevGwlwJ/2ZohM
	 EmYVUEmOFH46IJfRmvIbbiAxvDpXUI4w58o0yWEuSZBdNM4GnpBLBII9i4DJND1ufPjfm
	 TRN+LRmBIcOXResjL0g+APEI1VwVWJvdIclb2D1iTd06iB/CCOPU4rY5sbkfEeqtoasNj
	 Z7x/yDtOIYQdBoGPRBy0DR2FBfmjUqBbnzXgXfmCNwKofWf1O6WoyPxuKfLijhMFZ3qgq
	 Gc93kK7/G4dTWvG6HWomq4+/+VCYOORZpv+y0ecawGhS9tyk/oAht9ndYFJ9mWc/VGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913302;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=amMST4oUfBEGopgtMi/xY4BJ5f8GGOljHRUBMwVbYpc=;
	b=0OD6eIT7dgxr7O/VG1vYR7WPgLQ+yvDcy5nOOOXP2r0mRmGApMjpET/tP/wqmdkpueHS
	 Ei1meKaaRz1lzfwIDgf5WWoFwJBbvK2XCCtltCdtTH5oFzGJkg7SjTqOX4QBMUz+Sxv2i
	 0MH7f1Goluva845AnZqE4H6Ci8cRcqLrZ56C9E22dVkLuQdaYwppJVFGssUeNhEyN6vii
	 tTxCxJlcX1HdkALRcXYhje+kmuJjb0dv4tbIvfEkNbTnhw4H2gTVzorAVz3tnZ36CyGNJ
	 h40vSP5p4+2Y6rD/aTuhbUaUBpj8OIji/He24R7OYUhTbi2uERJqwC5FMAdEyjYYJaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UFfFJMlf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC4F606A331;
	Thu, 10 Dec 2026 14:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UFfFJMlf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C86601F0092B;
	Thu, 10 Dec 2026 14:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913302;
	bh=amMST4oUfBEGopgtMi/xY4BJ5f8GGOljHRUBMwVbYpc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UFfFJMlfNAnu1wvXAxI5axHv/rCHWqLvheS8wCc3rKlM+6MyfTI84nqGMDOFWEoo/
	 TmYEpPMHKSSrCbwDFJsboamDwffTX4Ewd0thQ5S1jZBgBcIklab5o4cv6z6jJUAFM4
	 gMm7XQJjt/FjWpds+Pevdd48nDGG2XMpMX9grCLU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20 ?= <u.kleine-koenig@baylibre.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 449/588] serial: 8250: Make uart_match_port() a 8250 specific function
Date: Thu, 10 Dec 2026 14:38:41 +0100
Message-ID: <20261210134043.339648505@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Uwe Kleine-König (The Capable Hub) <u.kleine-koenig@baylibre.com>

commit a0ffa28e874683cea74518936634155e89c27762 upstream.

The 8250 driver conglomerate is the only user of uart_match_port() and
in fact it already is 8250 specific as it uses hub6_match_port() which
is defined in drivers/tty/serial/8250/8250_hub6.c unless the dummy
implementation is in use.

Acked-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Uwe Kleine-König (The Capable Hub) <u.kleine-koenig@baylibre.com>
Link: https://patch.msgid.link/be86d77ed317b0e77249c9a2f4d68780c1f60f90.1786697789.git.u.kleine-koenig@baylibre.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[nathan: Fix conflicts]
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 Documentation/driver-api/serial/driver.rst |  2 +-
 drivers/tty/serial/8250/8250_core.c        | 33 +++++++++++++++++++++-
 drivers/tty/serial/serial_core.c           | 33 ----------------------
 include/linux/serial_core.h                |  2 --
 4 files changed, 33 insertions(+), 37 deletions(-)

diff --git a/Documentation/driver-api/serial/driver.rst b/Documentation/driver-api/serial/driver.rst
index c1db6a1a67c4e..975b0ba53e982 100644
--- a/Documentation/driver-api/serial/driver.rst
+++ b/Documentation/driver-api/serial/driver.rst
@@ -70,7 +70,7 @@ Other functions
 
 .. kernel-doc:: drivers/tty/serial/serial_core.c
    :identifiers: uart_update_timeout uart_get_baud_rate uart_get_divisor
-           uart_match_port uart_write_wakeup uart_register_driver
+           uart_write_wakeup uart_register_driver
            uart_unregister_driver uart_suspend_port uart_resume_port
            uart_add_one_port uart_remove_one_port uart_console_write
            uart_parse_earlycon uart_parse_options uart_set_options
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index e8363c8e0f612..71ceb3adce5f4 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -626,6 +626,37 @@ EXPORT_SYMBOL(serial8250_resume_port);
  */
 static DEFINE_MUTEX(serial_mutex);
 
+/**
+ * serial8250_match_port - are the two ports equivalent?
+ * @port1: first port
+ * @port2: second port
+ *
+ * This utility function can be used to determine whether two uart_port
+ * structures describe the same port.
+ */
+static bool serial8250_match_port(const struct uart_port *port1,
+				  const struct uart_port *port2)
+{
+	if (port1->iotype != port2->iotype)
+		return false;
+
+	switch (port1->iotype) {
+	case UPIO_PORT:
+		return port1->iobase == port2->iobase;
+	case UPIO_HUB6:
+		return hub6_match_port(port1, port2);
+	case UPIO_MEM:
+	case UPIO_MEM16:
+	case UPIO_MEM32:
+	case UPIO_MEM32BE:
+	case UPIO_AU:
+	case UPIO_TSI:
+		return port1->mapbase == port2->mapbase;
+	default:
+		return false;
+	}
+}
+
 static struct uart_8250_port *serial8250_find_match_or_unused(const struct uart_port *port)
 {
 	int i;
@@ -634,7 +665,7 @@ static struct uart_8250_port *serial8250_find_match_or_unused(const struct uart_
 	 * First, find a port entry which matches.
 	 */
 	for (i = 0; i < nr_uarts; i++)
-		if (uart_match_port(&serial8250_ports[i].port, port))
+		if (serial8250_match_port(&serial8250_ports[i].port, port))
 			return &serial8250_ports[i];
 
 	/* try line number first if still available */
diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index 8847ebdcca2c3..ffbb13addbcd6 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -33,7 +33,6 @@
 #include <linux/uaccess.h>
 
 #include "serial_base.h"
-#include "8250/8250.h" /* For hub6_match_port() */
 
 /*
  * This is used to lock changes in serial line configuration.
@@ -3249,38 +3248,6 @@ static void serial_core_remove_one_port(struct uart_driver *drv,
 	mutex_unlock(&port->mutex);
 }
 
-/**
- * uart_match_port - are the two ports equivalent?
- * @port1: first port
- * @port2: second port
- *
- * This utility function can be used to determine whether two uart_port
- * structures describe the same port.
- */
-bool uart_match_port(const struct uart_port *port1,
-		const struct uart_port *port2)
-{
-	if (port1->iotype != port2->iotype)
-		return false;
-
-	switch (port1->iotype) {
-	case UPIO_PORT:
-		return port1->iobase == port2->iobase;
-	case UPIO_HUB6:
-		return hub6_match_port(port1, port2);
-	case UPIO_MEM:
-	case UPIO_MEM16:
-	case UPIO_MEM32:
-	case UPIO_MEM32BE:
-	case UPIO_AU:
-	case UPIO_TSI:
-		return port1->mapbase == port2->mapbase;
-	default:
-		return false;
-	}
-}
-EXPORT_SYMBOL(uart_match_port);
-
 static struct serial_ctrl_device *
 serial_core_get_ctrl_dev(struct serial_port_device *port_dev)
 {
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index bdc214386e4a5..f39a8a4112733 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -1136,8 +1136,6 @@ int uart_add_one_port(struct uart_driver *reg, struct uart_port *port);
 void uart_remove_one_port(struct uart_driver *reg, struct uart_port *port);
 int uart_read_port_properties(struct uart_port *port);
 int uart_read_and_validate_port_properties(struct uart_port *port);
-bool uart_match_port(const struct uart_port *port1,
-		const struct uart_port *port2);
 
 /*
  * Power Management
-- 
2.53.0



