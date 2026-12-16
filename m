Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439648;
	b=z+jWO4rLusWqz79cKXPLaDauwt1o/pVGZ/yOsEo+CasN/8axiCUfPQG4aTUcABps/mAt
	 JDVUA+9ipCd/v/qwokczFpiaO9cfNMz/Qkv6NVNDfZue3Fla0IWG/WE1moDa2OMOZygWy
	 o4bpOjzC4LRAUe+DaXdLkj5K8H3F9GlJdwkvcPPfrLbcikndv6LJ41nVstDlPnRc6Gxny
	 OwON+CmnUVAmc9RdUlcxK9j+Bc4fhfOD6cN5dHuBpKYCztZKGUmxjqja9LtXrt2RU6pI5
	 oUN7hKoSrj3hBG3a1fW4mdjRQNxv/DxJUYnDu+VctJ0Q3VN3z8VEkS/0VGU/Yn0BCwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439648;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kTs+KUEx46cWi0DyB11b05MDlHT2vQkAjKfC48+f1HA=;
	b=fuZjZCPZjwss2AezE4NxetwtShaZWGxfZNFxq3nc6J13cVXNf+xgrtCsIYWLaQMbEHUP
	 3XiyzIQkkwuBlylCGPvYn2mQSFZsesfs7HH7AmBrShLcbiToClINMukDe1YdN7k8jmG7h
	 KvaEyUkBKlQfRXdRJ4kE0/OVeJEXdVxuRjUitHIpK/eKAkWYqqPMqqXRVB2uw2cvqINNF
	 b2ewsbOp7EsfMQ1OwPQ5sVIno8mniN0QHaw6Tnl9is/X5+sPs3fffkOPLGn55lUBNZc1A
	 mK9Hh8viW79sXtQyERQFFtfUJPFa2d5bXiShGLjfYKUnKcnZ8X8q2Q2IEeDns6UKJnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ontRzv+C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B62606A31D;
	Wed, 16 Dec 2026 16:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ontRzv+C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 234BC1F00936;
	Wed, 16 Dec 2026 16:47:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439648;
	bh=kTs+KUEx46cWi0DyB11b05MDlHT2vQkAjKfC48+f1HA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ontRzv+C3Ez0KtUzpJNK+/DpfQAazfJ9J7zu70X9fOED5/iDIsYtNjubV8WR5K4yx
	 5IlzlMyYzIyMgi953eQSsd85xMIAtaUNoA6A95lm2+k7EA7syaekw6QqY/k7Cx6S3P
	 ckul7vquivMqp65I4BlPXE8b0HlEjgmCHSSOu0/g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mateusz Nowicki <mateusz.nowicki@posteo.net>,
	Linus Walleij <linusw@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 773/986] mmc: mmci: do not count a data CRC error as a complete transfer
Date: Wed, 16 Dec 2026 15:50:32 +0100
Message-ID: <20261216145347.446045406@linuxfoundation.org>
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

From: Mateusz Nowicki <mateusz.nowicki@posteo.net>

commit f904000c6cd503a7c81c6424dd6bbcccc4043bee upstream.

With datacnt_useless (STM32 variants) success is 0 on a data error and
a CRC error subtracts one from it. bytes_xfered becomes 0xfffffe00 and
mmc_blk completes the whole request as successful, although the
controller stopped at the failing block. Reads return stale data and
writes are lost without any error.

Tested on the STM32MP257F-DK eMMC in HS200 with a forced bad tuning:
without this change 5 of 14 reads returned zeros, with it all 10 reads
were correct.

Fixes: b79220b3e0af ("mmc: mmci: add variant property to not read datacnt")
Cc: stable@vger.kernel.org
Signed-off-by: Mateusz Nowicki <mateusz.nowicki@posteo.net>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/host/mmci.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

--- a/drivers/mmc/host/mmci.c
+++ b/drivers/mmc/host/mmci.c
@@ -1422,8 +1422,9 @@ mmci_data_irq(struct mmci_host *host, st
 		dev_dbg(mmc_dev(host->mmc), "MCI ERROR IRQ, status 0x%08x at 0x%08x\n",
 			status_err, success);
 		if (status_err & MCI_DATACRCFAIL) {
-			/* Last block was not successful */
-			success -= 1;
+			/* Last block was not successful, nothing counted when DATACNT is useless */
+			if (success)
+				success -= 1;
 			data->error = -EILSEQ;
 		} else if (status_err & MCI_DATATIMEOUT) {
 			data->error = -ETIMEDOUT;


