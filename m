Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935089;
	b=iaiJo6wc8EzoFvz1WEiEx1nJumC+aQAFUkIPPA+u9q3aXQ0xkiLTZo7aWdAsu6OuEa2u
	 lC2vlWyydJt1fLfQKKPuKN+oGNm7Qcm3GQVwRsy1bC0Y7Bqm9yaL6CguL/+CavkUEI3tJ
	 W3wru/aHJrxvAGatLM4WnOuWntlRh3w+21LVEP1nMR4pydkGuRK6acrC+7vdklhWzWQkk
	 c485gWWLdSGzLn7bqkC41v9TEAon8c5Jx7oNmpg8t39DqgVSSK7A2Tqi/BcNWz0X16QlF
	 Mdk3raqgxso33EjpB/APPVF/aHZbSP/xZ/33FNYlC/vG/bZbAtmN4irZmGTR8ROO4ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935089;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DoSc06g8aqghEKuyNpy3MSTgw8MB8W6+QbXZEhUEGLc=;
	b=rSRKjCzjovueZdLZ9SCC+rFIjvtuejokFkPYKFQUnThBxQmWB5e587c63p0v6a1ugJ1I
	 ARGnU65ZlVEvt6B/CZ1GC5B2LbbfwY6JN073LW49MPEGasFN+CXVSy3nAw8KMQdMPYHxv
	 0NlQFGohsWsJjf9o3eHaFm4EZK3+18g0qFB23TYS/feqhEnDV0mkdgqdsbOvv08RMwy5I
	 ++cVirhYETFORvQzSsEpgZXvjWKhv8zQxNCu46cY1cXCDN4rZD4rscumnoXvse00FOX8R
	 OVQien8gvzgPYoHAZWsGcvtWi0FM5roD5qInwFU3eMhPO/PNpwaUs2pqZRtEddvd12w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HEHE3dq5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB780606A33A;
	Tue, 22 Dec 2026 10:24:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HEHE3dq5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC0761F000DB;
	Tue, 22 Dec 2026 10:24:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797935089;
	bh=DoSc06g8aqghEKuyNpy3MSTgw8MB8W6+QbXZEhUEGLc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HEHE3dq5QAo6XvM4tJZnv93gpURS3WpKqQUTQfYxnI1CYtY4vHTLjc9lD+Nj3b+Ia
	 QEvnRz1hjSu7M3u0cPwhUrykAzKvKzMmgQgnLrUhrbnlTP5nqMa3rMVvUrD0ivXRQt
	 XaniSSIJ+ZyYkKuKWdZI7X73Vl9ENSoigXf4slSzOuW5sUUmLHWrHPSVdTYKTGl+yB
	 cdUQkdCnCUOFKEMuaMZDT0kJFnoMLnr6+BF4a3cMA2cX2uTC8xO9XHu7mnukuPlchH
	 51HC96Zw9y9XXuOGoIPlemd6nb1j4uzI6QxX4jaiyq9f8OlZ9i/nlUsb5k+hR5Jbfn
	 0MFwo9Udn0CRQ==
From: Sasha Levin <sashal@kernel.org>
To: David Laight <david.laight.linux@gmail.com>
Cc: patches@lists.linux.dev,
	stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH AUTOSEL 7.3-6.12] soc: fsl: qe: drop GPIOD_FLAGS_BIT_NONEXCLUSIVE
Date: Tue, 22 Dec 2026 05:24:47 -0500
Message-ID: <20261222102447.2396961-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222072219.4a8c48f4@pumpkin>
References: <20261221171316.1184659-1-sashal@kernel.org> <20261222072219.4a8c48f4@pumpkin>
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

On Tue, Dec 22, 2026 at 07:24:51AM +0000, David Laight wrote:
>This set of nearly 1500 patches got copied to lkml.
>That doesn't really help anyone.

Yeah, that was a mistake, sorry about the noise.

-- 
Thanks,
Sasha
