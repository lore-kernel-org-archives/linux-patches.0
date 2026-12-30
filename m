Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663531;
	b=nk1j30MMAV7T/u4blPLFma9aBCovMMM9E2wwg8xvItD/oWQ7EEVb4aMUeuUnGIcmdM9E
	 /7UzihaK8lFcEFP0aDgrpDKbD5x4g/3wjAVOfZAbB7jjf0H64TZ0qxB+Grc6AbdsItr4R
	 NG0P34o8iL02sdZdZ/tnMSY+7vWdpzBrcYIuLgxdRkyLV6Ts55QRtjwlS49pdnf9AkG34
	 uZcQ0Ld6zpNBTm3joscV6MqVym2Qp8GwmH7Klnx1V/f/vvoQ4LJRLPfa9uI6IpQ1QoS1i
	 cf9Quf+WCFEBv/zJowJkRuDp8xUaLVws0EKGmzbDNplt7NyOM86fR7ZU9gX1NCir0mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663531;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WgYKs6qXYJZ9xRzoX8hMig9n5lzfCH3fJffFV3uAyts=;
	b=fFvdc16IdfRKt0owZNwJvub55RB8YwIJ6dQ6uhSVzqo6C+aZTw7B1E53QJKQUgrf6AZr
	 MlE3Vbj8t4i3n9HrHppBGuIA0iOT+EjfQ53YN0BuPlcioTSpz+wwUPvINVcykul4m11LV
	 G1Tw7eVmd1Pj80L2v9iQYu8N1uvEXoup3Prsa9Fi8ffXhkVDGa4kXUWtwxQ3Gue8Wo1fc
	 T6AdKeb/sMDIj1Lupa+Be/qtFCHjlBkjmCbVpXVaT8PK+q6zt1CF2plUI/MoEG7BomzGd
	 v86C7V8VJOoiHRPcQfzMim9cX4MnqpexPc2WfqiOmG1loANIvzcXdy3e16u7dZikZbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jkcBakV/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E71BB606A685;
	Wed, 30 Dec 2026 20:45:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkcBakV/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BD941F000E4;
	Wed, 30 Dec 2026 20:45:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663530;
	bh=WgYKs6qXYJZ9xRzoX8hMig9n5lzfCH3fJffFV3uAyts=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jkcBakV/j1QaSDdqkx1nVrDVEQDjvLhIp3xP2qo7YN0HCK9EWWii/CBbAmfCrt+nS
	 xgbpzy0pHkwKPPzp7r62yK1gNxKWISYbn3f90W1C+CcES3ddZLRrLmBdJAFhcx3gXv
	 2D7CLw9IrK8twv4G5FYndiJe05YEY4i/EKjDjsA4OKo31KXVviBNGObkN71+0PNCEf
	 Mk+z1fX7ws4P90qOA9Iajian6zy+7flSHvjJU53Vt3h6J20C26tT63C73XgioMpuaF
	 XCJMSEuPwMs7tmCsyQ2mhPCocDmUvoXenHbeyiut06auWL8Dk+T7TBkn6I7vBpMBEX
	 tetzuIz4sQtjQ==
From: Sasha Levin <sashal@kernel.org>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	patches@lists.linux.dev,
	Nicholas Dudar <main.kalliope@gmail.com>,
	Johan Almbladh <johan.almbladh@anyfinetworks.com>,
	Alexei Starovoitov <ast@kernel.org>,
	daniel@iogearbox.net,
	andrii@kernel.org,
	paulburton@kernel.org,
	tsbogend@alpha.franken.de,
	bpf@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] bpf, mips: Add JIT support for unconditional BSWAP
Date: Wed, 30 Dec 2026 15:44:55 -0500
Message-ID: <2026-12-30-1-daily-reply-0023@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228073327.52639-1-pepe.schlehofer@gmail.com>
References: <20261228073327.52639-1-pepe.schlehofer@gmail.com>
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

On Mon, Dec 28, 2026 at 08:33:27AM +0100, Josef Schlehofer wrote:
> could you please queue these five commits for 6.6 and newer, in this
> order, before this patch and "bpf, mips: Add JIT support for JMP32_JA"?

Queued all seven in that order for 7.3, 6.18, 6.12 and 6.6, thanks.

-- 
Thanks,
Sasha
