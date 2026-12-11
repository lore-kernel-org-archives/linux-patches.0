Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985700;
	b=dJ8c8Lv46DIwF3W7laR4KcY16PyCWdBI7HzT23tFRqQLeYbphL8s0D5LqT7Ev8XgDixD
	 65r5PwjqYfQNy0gaqvAVpom6wNTUaHuJQuD6qaRsB7aZ4Rshru2OHCYn9aKRgl9UZVkw5
	 kU0PsLXmurgwwqqw7PsGGrvueWvtWp+RNRZT+s4XV+qjVH2FKc1SfZKtySUan91PLENm5
	 ozrrWI65bHECRubsvfRmycUId7dGKq21zWy3a0Uh6bhoGDSFyWi0vyCot9vkLi8d6FazQ
	 jrlhiKCc968z0/gw8UBy5Gz48aAXxM1gI54xXoWXbB1fblI2idROxUDrZd/qnPuq0pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985700;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gKNOS2SU49ggsfb/+SLY8KoXcairyk22BDQIvplEW4E=;
	b=mHVgPED7IRM6dHZfVahylRHey5h0AxhklPiwSS4YKkFV0iyaHzDMIp3NWxZHcHmz0HIR
	 CLIDG38VdQy8w+i37s+1IEuGoApHu0kJdfaEt7ZBUZ9IioPtIwNineM5aXi9JrKI8V/rC
	 ba9fTM4j5cdUlNftCe9lbme0/6UXaAs8k29ueSWZeO7TiM/TnjtpUjqDNY81loanNK1Jy
	 +eYi40cFQrwY4TCmyWaX25TSuLYZ5Af1C/whpUBZvr2OPhawVbaA9Fh5cSv9/c+tbUiNS
	 /OWg9gWGu0Xm7CocyTK1nj/nfcMkil1nR5NQUZD2acLOxPqE6Mu+ZYC8eSkYW6Aj9vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cCv6lMt9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7382606A31A;
	Fri, 11 Dec 2026 10:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cCv6lMt9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E082D1F0093B;
	Fri, 11 Dec 2026 10:41:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796985700;
	bh=gKNOS2SU49ggsfb/+SLY8KoXcairyk22BDQIvplEW4E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cCv6lMt9iKZe+Zq0yedOySinDCoxYIpgCKYqWAeJ/0lqdF8o0/+NGoSONTMaUusLy
	 EzVEV8qfnF3VCtc2l3dowVxHP0CvbiD4SMHuBpGe0zk5ffD7VmuZXvIXMui8wMagFE
	 7HZUbd7V0QYTablfxZtt8yNRIJnaAwtyCal7+xgI=
Date: Fri, 11 Dec 2026 11:41:37 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Antony Antony <antony.antony@secunet.com>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: Re: [PATCH 6.18 318/588] xfrm: state: exact mark/mask match for
 SPI-keyed control-plane SA lookups
Message-ID: <2026121124-luridness-unnamable-b518@gregkh>
References: <20261210134031.977578958@linuxfoundation.org>
 <20261210134040.184262837@linuxfoundation.org>
 <axu74EnbSCdsUZY3@moon.secunet.de>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axu74EnbSCdsUZY3@moon.secunet.de>

On Fri, Dec 11, 2026 at 10:01:20AM +0100, Antony Antony wrote:
> On Thu, Dec 10, 2026 at 14:36:30 +0100, Greg Kroah-Hartman wrote:
> > 6.18-stable review patch.  If anyone has any objections, please let me know.
> 
> It is better not to backport it to anything older than 7.2, becasue the
> users may see it as behaviour change without and related patches
> 
> a9d155ea9b44 ("xfrm: add XFRM_MSG_MIGRATE_STATE for single SA migration")
> 
> Please drop it.

Will drop it from everywhere, thanks!

greg k-h

