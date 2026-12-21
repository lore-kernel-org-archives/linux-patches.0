Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869526;
	b=i1AMhEpQGaWkg3PfUxpU3OmAUFv2RBYcHC1kDk7C2kbzobjq8IIp4laDjWDEWz300e0F
	 t3EIBKqa3MtssVDAlIkeGyR/gTfl2vpCsR8NDCGuEVP//bs/7ZyOQ/nDVo30rpaU+oQcW
	 EQ5TrkiZUiWa0Lolcy1e7s4+ucb28JMU7O67M8nV+0luXc4Ar0oJFjF3v73nwD+0L0X5O
	 pI9dvaRpE8nsntrJxbo1d8wafxE5ABDD72JmE2uFTdSP05m6twftF/+Zty2Nk/4yuFwn3
	 fXX5CRkZL2WF2Pl1fwWOv5wJURpwbJko2ewbQR5Y2JqgyRQGkV6SqJKNVu0tEdoKwiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869526;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9zVGwvNt5/+DwqEQAKo9gc2pPGElvR0GaWqdJSBJmkQ=;
	b=VGJThuV/ISvNQLiGNjPeg5McsqiRmMqCN75FD6Y4h81GtPE455ScCVfvmRf1FG531NbL
	 efPRTtqxaJWbnUcVTUqwE1VoNnGbR+UZCujtcojyleOGlI6cRwDbm1y4P8U5N8qmuaivu
	 /x7GthFfQoKYNcsNNs5bHBPQDuk5+W1xMOmoYTcxUq+4y1/ek5pLC0pmutpwGKYvJ89Qi
	 Y5EC5WsHZMf/cmOQoQvGfVJRAsFAASTWkmPWf/ze75wpcdH1JXrPUPf6B8suhB4VA2z1R
	 e3WOMQCzuRE4I9y8uUekry7v9zKdRCJgD9cVFZ7lWH3Uw9NdU2Bj14lUJZJTOS9/2nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z6S3SItr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BBB606A339;
	Mon, 21 Dec 2026 16:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z6S3SItr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 611CA1F000D9;
	Mon, 21 Dec 2026 16:12:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869525;
	bh=9zVGwvNt5/+DwqEQAKo9gc2pPGElvR0GaWqdJSBJmkQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z6S3SItrUJbrSJ5SrURq/HKzI2uoktplEjj3KH+pW73+qT9/YxHBPHf6ofWBVk5nX
	 jjUn4EU34q9qQdwcNL6z987GEpY6JcJRFYaWM2lq6xZu+JA/uNe+EF7UDpwu3TdlTt
	 pWrRzrkxMzj5jxVBgG5NxnHDrnnPdL35Vdu9GekY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Swark Yang <syang@axiado.com>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 6.18 069/336] i2c: cadence: Preserve control register settings when clearing slave FIFO
Date: Mon, 21 Dec 2026 16:50:10 +0100
Message-ID: <20261221155104.929235656@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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


