Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868731;
	b=n74j+rjs0ptB0mI5OQY93mmkCPJlqRUfiRHETK91qN3vkm+ew+7dBoj9tcMBRGHH4p94
	 +j5nsL+2ldaSYrCOT1ZmHaA9cA/uPmCjiiX0rJ8v34E9qMAn6nMw8tmfXksnWDgmzx9ln
	 3a0WKK8BefFzcHcbN01WjHY404x78uk2b2ck7H4w0Fs07wS6xHHRhTIpPwfHWAG4LhGhv
	 znMwjFzzdOehSEw5dPmdyw7n0C2twCSyMd7O5BfisyBY114obEYQMWRnHM+iA3f5015Do
	 d2hszXtmEyyxW/X0VpQDMtI+gF60pmWIEgkk1StSUdDo8ZNJV9SfUYXY9NpCKsZ4+Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868731;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oUA6PyAZ+XwZTszkbc+cf2GMzMo7/JFQ+9gfsqgjP0M=;
	b=hIlinaMhrUZEKMwC1fldFs1WT8dzUrtG+kE/UFV3id3bBcb/DoCoTG0R/xF6C+MBMdKU
	 FaxZTKM4FsnMsmPywTfhGC0x1pthDgenzzc9j4i/RE70r1SgNW/qOEoJbpA5f+BmthYvB
	 W2MdtQXWvowaHw/HHQ3EIZ5BOJZO4RVJK9anVPiUfKk1WQNNyfb3UCz9B9GYpDp5L9kw4
	 uZjv/cr9lAU9zYw4wJLz9i1+4HshZ0d5B8k7oBJ8LiSU6lJL2kE2SDZarQItoOj56GsKw
	 +K3apjXA6pys748U04ONKfWgB8O3i53h5UiGhuEKfqQNh0aSE1bhmu4P0rvHcmziYXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kgfA31y7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D830606A31A;
	Mon, 21 Dec 2026 15:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kgfA31y7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC61B1F000D9;
	Mon, 21 Dec 2026 15:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868731;
	bh=oUA6PyAZ+XwZTszkbc+cf2GMzMo7/JFQ+9gfsqgjP0M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kgfA31y71IaveCbShdPCLXxQdU2FLyAfUzi0S8cXi2nLXoe05dLZrOc2TWH70ry1+
	 ahMEjuSp98OAyqPEYGz6EFzxNl0wXq30V8w/MaWTDLui773jdr4z4jT3UK43cSVzU/
	 LElMCE3j1U2ociBEDks90FqcUeH3i+vnFq/DoFg8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Swark Yang <syang@axiado.com>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 7.3 113/359] i2c: cadence: Preserve control register settings when clearing slave FIFO
Date: Mon, 21 Dec 2026 16:50:13 +0100
Message-ID: <20261221155108.693374936@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Swark Yang <syang@axiado.com>

commit 79c87fd0ab2745f48922830fa24f804aa2ff5e8a upstream.

When the slave interrupt handler sees a NACK or a FIFO overflow or
underflow, it clears the FIFO by writing CDNS_I2C_CR_CLR_FIFO to the
control register. That write replaces the whole register, so it also
clears the DIV_A and DIV_B fields that cdns_i2c_set_mode() programmed
when it enabled slave mode. The controller then keeps operating as a
slave with both clock divisors at zero until the next mode switch.

CLR_FIFO clears itself one clock after it is set, so a read-modify-write
of the control register is enough to flush the FIFO and the transfer
size register while keeping the divisor settings.

Fixes: 1a351b10b967 ("i2c: cadence: Added slave support")
Signed-off-by: Swark Yang <syang@axiado.com>
Cc: <stable@vger.kernel.org> # v5.8+
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20261207-cadence-slave-fifo-fix-v1-1-6b111a1cc8b6@axiado.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/i2c/busses/i2c-cadence.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -444,7 +444,8 @@ static irqreturn_t cdns_i2c_slave_isr(vo
 			  CDNS_I2C_IXR_RX_UNF | CDNS_I2C_IXR_TX_OVF)) {
 		id->slave_state = CDNS_I2C_SLAVE_STATE_IDLE;
 		i2c_slave_event(id->slave, I2C_SLAVE_STOP, NULL);
-		cdns_i2c_writereg(CDNS_I2C_CR_CLR_FIFO, CDNS_I2C_CR_OFFSET);
+		cdns_i2c_writereg(cdns_i2c_readreg(CDNS_I2C_CR_OFFSET) |
+				  CDNS_I2C_CR_CLR_FIFO, CDNS_I2C_CR_OFFSET);
 	}
 
 	return IRQ_HANDLED;


