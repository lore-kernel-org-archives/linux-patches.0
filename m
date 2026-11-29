Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978847;
	b=Rrrpgistcd8aiolbDEFtOo/wpCrhBUW88ZfNMR1Hwsa3Bu4cZCRdvzNv3Acg3r7kstnf
	 qNJHF892DetimAydENhvc7wAO+nLP4qIkS9csZDJQX6TbbQREnCxBup8Xxd4/rIeWgIhO
	 Bz3c81dBNNLgZ9HkTcRfW53ZwXkrSjMN0X5axj0E2Ujr25sNapM/lweXlyDmL/x076zZE
	 DJet88JLG1AKMW050YzVVBuYMpLyi/sJ2hgafkmKtIHbeAvacDzs5y4T08KRf9U4xsnyj
	 uFlY9LfoX39cKhr3R98EXzkiXOCczdIHgaCIBxDhut6+i1+clxVmdorLUk1Kdmo2n5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978847;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=R4aIW/F7/Vps36ZXU/57L1g5ACSVNiiD6xRMalov/r4=;
	b=Sf3+bevCUGT0zEuWeOysJoHqJmocGTXWjJnlsrbYFbOKGohF0PCvM8/5c3A9vNjjg0XV
	 PqISAI2ld/0denBL1/lKIGtTTLSQPzRG9R/AV9j5w0FhEpkxDizsgG7WyIfPDQw+chCbU
	 xkcylF1k7/BLGUqWiJ1kVmkKRicIAkyWBuNsLje40ZTTLiwbLEYdPD7Y0ZxqVoPuqJ/GP
	 t5zPg/+ilcaEwdIw2XthlXVK0+QTYSPhgBrBNnMBTZexCrgv/ZutBwKsqiA779j3TBPJn
	 8lAB/gP3ks06aPwZO6WYHMqoFa7hH/Q6md+2Sm5f7s6mlUfM2B3WZjBurWj7zmpmoWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dz4j+X9t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 167DA606A31C;
	Sun, 29 Nov 2026 19:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dz4j+X9t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6A451F00898;
	Sun, 29 Nov 2026 19:00:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978846;
	bh=R4aIW/F7/Vps36ZXU/57L1g5ACSVNiiD6xRMalov/r4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dz4j+X9tf02cN+dVQo7rrzipJmGek0qnaMIZxnWWZxnYANI/4oStJdwHLJ/VghFp0
	 I5SeDarMmDNpbL85qVjzquas7SB8FcMb0+Cz5NlTntDtjh/5MjkgQgp0kUl9bClzU/
	 6PpiRePc8OG7GGfrPWrE6BII3OBL+6ZFNSKMVX39T0PU2/5y3hRHrmmVHAFyv92xRG
	 zJd/BN3Lb/7KygKlKpBWWClwRDvGFpiFGAOLfMumFQGa1BUjPg+L/9Lim8szj9Jczu
	 Hh3L9n2T5S1gC5AfeFsLsCBvYpM4fOH7iUzQrsWlwK1xR7k0i2j6PlgL8MRcWMI+83
	 WPosjdVlnjOTQ==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	patches@lists.linux.dev,
	Johan Hovold <johan@kernel.org>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: Re: [PATCH 5.15 295/319] USB: serial: io_edgeport: serialise MCR accesses
Date: Sun, 29 Nov 2026 13:59:59 -0500
Message-ID: <2026-11-28-1-daily-reply-0032@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cf2288c1-321a-4ead-b43a-255db38b11aa@oracle.com>
References: <cf2288c1-321a-4ead-b43a-255db38b11aa@oracle.com>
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

> Upstream first applies febadc65a4ef ("USB: serial: io_edgeport: move
> initial termios update to open()"), removing that callback call.
>
> Lets drop this backport ?

Rather than dropping it, I've queued the prerequisite directly before
it on 5.15. 5.10 has the same problem and gets the same fix.

-- 
Thanks,
Sasha
