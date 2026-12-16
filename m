Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435878;
	b=UThubgBUm5bWru6JoENFN9bCgfenIkc1U3vPJLUvbvJB97HwgL+ZqlzKp89/OmzW0GtI
	 3zTrm/T0iBdU5FoxbsQfQadRD7Ejn1DgPPso64sjySnsp2F4J10/HvEo6FUVVgg2VRkaB
	 lY3ytQ2NEp7TEa5YBQhtKrXU31OOu0wHI05bt5sYi0FghP2maKi+bT2smT7WT9dElcwuY
	 NcgEwv716/WvypeW0WhOieIMqKCXDP62E5/5p+yD8pwkSPOJ7M1uKMYbh7xppkCtLTMMC
	 wjAeoRm2yKExzDQuUQIQnt6rvXfbWDtmuUxWiTyjsTeRxRKLDHWw0ER6l1UeQQ+p6vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435878;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vUCsbNFuZjqiWR06GsiHtmaKhLkgjhy9/Tsu2ElPFlc=;
	b=KDpPQrkzesFSyT69qJTroAqQLFMAEWYzXO1nVMPRcHVebZqmCP05heg4Q0BCxMbfXvS4
	 dIBTeMh/Kc4PjgLfcgHQoFYdDyOcWduMAsbFZHZWoHJ06aQNsU4gvqu6xguoB/guIlSxZ
	 V68n2zyMOtg4LGJAZvuy5EdHm0FOnoVtk3n+04cIfMLRg0hP0ONmG2SMg1H4zuykWYa+o
	 1KmxyX8UokVS4mW2fBJ1919Gp94UBykwWj4TMCySeCbSqlQyeW8EY4ueO1Vpryt4rzPWD
	 upGkXNsmLgWRCL8cLkhRnzAMzG7IXkgG1Y7FCIQMP4jBOzuwNWhmUaj3+qFs9HpU7QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZnlM0uDl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE03D606A31D;
	Wed, 16 Dec 2026 15:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZnlM0uDl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EB8C1F00936;
	Wed, 16 Dec 2026 15:44:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435878;
	bh=vUCsbNFuZjqiWR06GsiHtmaKhLkgjhy9/Tsu2ElPFlc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZnlM0uDlOVt5Ap2hlbsCGwRvSmjyeQIKkj14iV+w3MHkFul+3Q1Z/bJpjA8xaiRv+
	 RwGxgftvBRxF3rT1HaM5tm0Eha4QtFwP51G4cK2GAS7wh0RuZyZyOmj1PEQdtzN0Qw
	 48MFCstbzc3J4TwUlpdbcHSVtCxc/5AAicYmTvZk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Markus Haberlander <markus.haberlander@rosenberger.com>,
	"Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 7.3 0855/1124] i2c: cgbc: Fetch the status of a write transfer
Date: Wed, 16 Dec 2026 15:49:56 +0100
Message-ID: <20261216145404.259930546@linuxfoundation.org>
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

From: Markus Haberlander <markus.haberlander@rosenberger.com>

commit f67ca96ad26f2302c45a0b47c03418d1e778ec30 upstream.

A write transfer sends the I2C command to the board controller and
returns without reading the controller's I2C status, while a read polls
the status until the controller is no longer busy. The status of a write
is therefore never fetched:

- the write reports success before the bus transfer has finished, and
  an error such as a NAK is only reported by the next transfer;
- the controller keeps the status of the last write pending. On a
  conga-PA7 (BIOS PA70R026, board controller CGBCP032), a board reset
  with a write status pending does not power the board up again: after
  a reboot that follows a write on the general purpose bus, the board
  stays off until it is power cycled.

Read the status after a write as well, as the read path does: poll until
the controller is no longer busy, return the error it reports, and treat
any state other than idle as an error.

Tested on a conga-PA7 with v6.18.64 and "i2c: cgbc: Propagate hardware
errors when polling read status": without this patch, a write to an
absent address returns success, the next read fails, and a reboot after
a write does not come back. With it, the write itself fails, the next
transfer succeeds, and 14 reboots, each right after an acknowledged or a
NAKed write, all came back.

The patch and this changelog were drafted with the help of Claude
Opus 5.5 and reviewed and tested by me.

Fixes: 6894f640b8f3 ("i2c: Congatec Board Controller i2c bus driver")
Cc: <stable@vger.kernel.org> # v6.13+
Signed-off-by: Markus Haberlander <markus.haberlander@rosenberger.com>
Reviewed-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
Tested-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
[Thomas: Use USEC_PER_SEC]
Reviewed-by: Andi Shyti <andi.shyti@kernel.org>
Signed-off-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20261207-cgbc-i2c-storage-devices-support-v9-11-4fa27a0815d3@bootlin.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/i2c/busses/i2c-cgbc.c |   16 ++++++++++++++++
 1 file changed, 16 insertions(+)

--- a/drivers/i2c/busses/i2c-cgbc.c
+++ b/drivers/i2c/busses/i2c-cgbc.c
@@ -254,6 +254,22 @@ static int cgbc_i2c_xfer_msg(struct i2c_
 		ret = cgbc_command(cgbc, &cmd, cmd_len, NULL, 0, NULL);
 		if (ret)
 			goto err;
+
+		ret = read_poll_timeout(cgbc_i2c_get_status, status,
+					status != CGBC_I2C_STAT_BUSY, 0,
+					USEC_PER_SEC, false, adap);
+		if (ret)
+			goto err;
+
+		if (status < 0) {
+			ret = status;
+			goto err;
+		}
+
+		if (status != CGBC_I2C_STAT_IDL) {
+			ret = -EIO;
+			goto err;
+		}
 	} else if (i2c->state == CGBC_I2C_STATE_READ) {
 		xfer.write = 0;
 		xfer.read = len;


