Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915603;
	b=Gefuc2JZZarHGgegrtbOWLKH7khbCytlkMdPM3txz7WNh3mB94yvfKf+wCzpcaVNafAA
	 mpAYdsE7/wVz0sM2oxKKq8K0898xWiF6RIT4AnitcZMTDnOTmAfoY01Ukimc3LvAHVR5+
	 w5wCZYlZ6fqHeIY8pPoF+gM0L8oIZIePzUHU+98syty8/zRK2epxylObxmLqryqBc3kA+
	 48JpF2yYjMbilYkxuHQaBVzRWSudkWs2scog1nwpK1JGGIk2O/ndOahhKb1wkndiuWV/9
	 GmEX3laYnWdZpWJn2L7TgnrMKJPoxPJ6GfQFD0EbjACrGmXQBryldHGqw5lO+/cUgdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915603;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u2/EWdB9gV90fBjPD3z81xyme7ofA0Bp5+C8ezAMqKQ=;
	b=QQNzl2ywQAgFs9loZMqzLNj28mS2JZnbhWYVhMEGrvDUG5deVwgCTXqOPSg1T0vo9RmX
	 bumrcbhmZPlVOeYFdu2qxlo5fZPm0dTmw0mRkzKt3BwLD+AuUD2uAOG8Hs9zvqnFqzdrj
	 zo2ZBQBtNRlxKT0gb8RmOQXYmfjAoFwBfv+szyDCTLltknrkU4bOiM4D7RMaTv5j8bG2n
	 yKGw2X0MAQE4zwfdrciSjm09QzwO1QakTXe0B+pg11cwlCV7mjuJBFOT78nx449gClBYV
	 KmVUc2gbMCD18/ovNS+3OUEL4jo6ZdAmkhcq3SlJJeF8L+xV5o/KdmSUFpCjmugjO3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sElFZyon;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B79AE606A31A;
	Thu, 10 Dec 2026 15:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sElFZyon
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0BF21F0092B;
	Thu, 10 Dec 2026 15:13:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915603;
	bh=u2/EWdB9gV90fBjPD3z81xyme7ofA0Bp5+C8ezAMqKQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sElFZyonoOTgm7963kuXtUiWB9o5/0i08PlTMXa/6QokZIQXjmphIvZLgZZb4qF9n
	 LxcTusfOPrHGefAA+qwr4DUUPuenZMue+Z56axvmPOtWa/QAPbvxJH/fKU1zrW1Jlv
	 V8jbS5TAmepRQ1vCDsUwBqMqsYw3m2OO6IYR5WVA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Easwar Hariharan <eahariha@linux.microsoft.com>,
	Keith Busch <kbusch@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	Carlos Maiolino <cmaiolino@redhat.com>,
	Chris Mason <clm@fb.com>,
	Christoph Hellwig <hch@lst.de>,
	Damien Le Maol <dlemoal@kernel.org>,
	"Darrick J. Wong" <djwong@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Dick Kennedy <dick.kennedy@broadcom.com>,
	Dongsheng Yang <dongsheng.yang@easystack.cn>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <frank.li@nxp.com>,
	Hans de Goede <hdegoede@redhat.com>,
	Henrique de Moraes Holschuh <hmh@hmh.eng.br>,
	Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Ilya Dryomov <idryomov@gmail.com>,
	James Bottomley <james.bottomley@HansenPartnership.com>,
	James Smart <james.smart@broadcom.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jens Axboe <axboe@kernel.dk>,
	Josef Bacik <josef@toxicpanda.com>,
	Julia Lawall <julia.lawall@inria.fr>,
	Kalesh Anakkur Purayil <kalesh-anakkur.purayil@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Mark Brown <broonie@kernel.org>,
	"Martin K. Petersen" <martin.petersen@oracle.com>,
	Nicolas Palix <nicolas.palix@imag.fr>,
	Niklas Cassel <cassel@kernel.org>,
	Oded Gabbay <ogabbay@kernel.org>,
	Sagi Grimberg <sagi@grimberg.me>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Sebastian Reichel <sre@kernel.org>,
	Selvin Thyparampil Xavier <selvin.xavier@broadcom.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Shyam-sundar S-k <Shyam-sundar.S-k@amd.com>,
	Takashi Iwai <tiwai@suse.com>,
	Takashi Iwai <tiwai@suse.de>,
	Xiubo Li <xiubli@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 091/502] nvme: convert timeouts to secs_to_jiffies()
Date: Thu, 10 Dec 2026 14:33:59 +0100
Message-ID: <20261210134025.614101668@linuxfoundation.org>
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

From: Easwar Hariharan <eahariha@linux.microsoft.com>

[ Upstream commit 6cf828d2fbebd41d26f8233624bab88e5afc323b ]

Commit b35108a51cf7 ("jiffies: Define secs_to_jiffies()") introduced
secs_to_jiffies().  As the value here is a multiple of 1000, use
secs_to_jiffies() instead of msecs_to_jiffies() to avoid the
multiplication

This is converted using scripts/coccinelle/misc/secs_to_jiffies.cocci with
the following Coccinelle rules:

@depends on patch@
expression E;
@@

-msecs_to_jiffies
+secs_to_jiffies
(E
- * \( 1000 \| MSEC_PER_SEC \)
)

Link: https://lkml.kernel.org/r/20250225-converge-secs-to-jiffies-part-two-v3-11-a43967e36c88@linux.microsoft.com
Signed-off-by: Easwar Hariharan <eahariha@linux.microsoft.com>
Acked-by: Keith Busch <kbusch@kernel.org>
Cc: Carlos Maiolino <cem@kernel.org>
Cc: Carlos Maiolino <cmaiolino@redhat.com>
Cc: Chris Mason <clm@fb.com>
Cc: Christoph Hellwig <hch@lst.de>
Cc: Damien Le Maol <dlemoal@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>
Cc: David Sterba <dsterba@suse.com>
Cc: Dick Kennedy <dick.kennedy@broadcom.com>
Cc: Dongsheng Yang <dongsheng.yang@easystack.cn>
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <frank.li@nxp.com>
Cc: Hans de Goede <hdegoede@redhat.com>
Cc: Henrique de Moraes Holschuh <hmh@hmh.eng.br>
Cc: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>
Cc: Ilya Dryomov <idryomov@gmail.com>
Cc: James Bottomley <james.bottomley@HansenPartnership.com>
Cc: James Smart <james.smart@broadcom.com>
Cc: Jaroslav Kysela <perex@perex.cz>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jens Axboe <axboe@kernel.dk>
Cc: Josef Bacik <josef@toxicpanda.com>
Cc: Julia Lawall <julia.lawall@inria.fr>
Cc: Kalesh Anakkur Purayil <kalesh-anakkur.purayil@broadcom.com>
Cc: Leon Romanovsky <leon@kernel.org>
Cc: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Mark Brown <broonie@kernel.org>
Cc: "Martin K. Petersen" <martin.petersen@oracle.com>
Cc: Nicolas Palix <nicolas.palix@imag.fr>
Cc: Niklas Cassel <cassel@kernel.org>
Cc: Oded Gabbay <ogabbay@kernel.org>
Cc: Sagi Grimberg <sagi@grimberg.me>
Cc: Sascha Hauer <s.hauer@pengutronix.de>
Cc: Sebastian Reichel <sre@kernel.org>
Cc: Selvin Thyparampil Xavier <selvin.xavier@broadcom.com>
Cc: Shawn Guo <shawnguo@kernel.org>
Cc: Shyam-sundar S-k <Shyam-sundar.S-k@amd.com>
Cc: Takashi Iwai <tiwai@suse.com>
Cc: Takashi Iwai <tiwai@suse.de>
Cc: Xiubo Li <xiubli@redhat.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Stable-dep-of: 4a5aeebf1a00 ("nvme: avoid wrapping admin_timeout and io_timeout")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/core.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 1173f6460f057..601426116f23e 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -4191,11 +4191,9 @@ static void nvme_fw_act_work(struct work_struct *work)
 	nvme_auth_stop(ctrl);
 
 	if (ctrl->mtfa)
-		fw_act_timeout = jiffies +
-				msecs_to_jiffies(ctrl->mtfa * 100);
+		fw_act_timeout = jiffies + msecs_to_jiffies(ctrl->mtfa * 100);
 	else
-		fw_act_timeout = jiffies +
-				msecs_to_jiffies(admin_timeout * 1000);
+		fw_act_timeout = jiffies + secs_to_jiffies(admin_timeout);
 
 	nvme_quiesce_io_queues(ctrl);
 	while (nvme_ctrl_pp_status(ctrl)) {
-- 
2.53.0



